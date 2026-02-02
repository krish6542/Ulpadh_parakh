"""
Fruits-360 Multi-Class Classifier Training Script
MobileNetV2 Transfer Learning for TFLite Deployment

Dataset: Fruits-360 from Kaggle (245 classes, 100x100 images)
Usage:
    python train_fruits360.py --data_dir ../Downloads/fruitsveg/fruits-360_100x100/fruits-360 --epochs 20

Output: fruits_classifier.tflite
"""

import os
import argparse
import json
import numpy as np
from datetime import datetime

# Suppress TF warnings
os.environ['TF_CPP_MIN_LOG_LEVEL'] = '2'

import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
from tensorflow.keras.applications import MobileNetV2
from tensorflow.keras.preprocessing.image import ImageDataGenerator

# Configuration
IMG_SIZE = (224, 224)
BATCH_SIZE = 32
LEARNING_RATE = 0.001
CHECKPOINT_DIR = "checkpoints"


def create_model(num_classes: int) -> keras.Model:
    """Create MobileNetV2 model with custom classification head."""
    
    # Load pre-trained MobileNetV2 (without top layers)
    base_model = MobileNetV2(
        input_shape=(224, 224, 3),
        include_top=False,
        weights='imagenet'
    )
    
    # Freeze base model layers initially
    base_model.trainable = False
    
    # Build model
    model = keras.Sequential([
        # Input layer
        layers.InputLayer(input_shape=(224, 224, 3)),
        layers.Rescaling(1./255),
        
        # Base model
        base_model,
        
        # Classification head
        layers.GlobalAveragePooling2D(),
        layers.Dropout(0.3),
        layers.Dense(512, activation='relu'),
        layers.BatchNormalization(),
        layers.Dropout(0.3),
        layers.Dense(256, activation='relu'),
        layers.BatchNormalization(),
        layers.Dropout(0.2),
        layers.Dense(num_classes, activation='softmax')
    ])
    
    model.compile(
        optimizer=keras.optimizers.Adam(learning_rate=LEARNING_RATE),
        loss='categorical_crossentropy',
        metrics=['accuracy', 'top_k_categorical_accuracy']
    )
    
    return model


def load_data(data_dir: str):
    """Load training and validation data from fruits-360 dataset."""
    
    train_dir = os.path.join(data_dir, 'Training')
    test_dir = os.path.join(data_dir, 'Test')
    
    if not os.path.exists(train_dir):
        raise ValueError(f"Training directory not found: {train_dir}")
    if not os.path.exists(test_dir):
        raise ValueError(f"Test directory not found: {test_dir}")
    
    # Data augmentation for training
    train_datagen = ImageDataGenerator(
        rescale=1./255,
        rotation_range=20,
        width_shift_range=0.15,
        height_shift_range=0.15,
        horizontal_flip=True,
        zoom_range=0.1,
        brightness_range=[0.8, 1.2],
        validation_split=0.1  # 10% of training data for validation
    )
    
    # No augmentation for test data
    test_datagen = ImageDataGenerator(rescale=1./255)
    
    # Load training data
    train_generator = train_datagen.flow_from_directory(
        train_dir,
        target_size=IMG_SIZE,
        batch_size=BATCH_SIZE,
        class_mode='categorical',
        subset='training',
        shuffle=True
    )
    
    # Load validation data (from training set)
    val_generator = train_datagen.flow_from_directory(
        train_dir,
        target_size=IMG_SIZE,
        batch_size=BATCH_SIZE,
        class_mode='categorical',
        subset='validation',
        shuffle=False
    )
    
    # Load test data
    test_generator = test_datagen.flow_from_directory(
        test_dir,
        target_size=IMG_SIZE,
        batch_size=BATCH_SIZE,
        class_mode='categorical',
        shuffle=False
    )
    
    return train_generator, val_generator, test_generator


def save_class_labels(class_indices: dict, output_path: str):
    """Save class labels to JSON file for use in the app."""
    
    # Invert the dictionary to get index -> class_name mapping
    labels = {v: k for k, v in class_indices.items()}
    
    with open(output_path, 'w') as f:
        json.dump(labels, f, indent=2)
    
    print(f"[SUCCESS] Class labels saved to: {output_path}")


def convert_to_tflite(model: keras.Model, output_path: str):
    """Convert Keras model to TFLite format with optimizations."""
    
    print("[INFO] Converting to TFLite format...")
    
    # Convert to TFLite with optimizations
    converter = tf.lite.TFLiteConverter.from_keras_model(model)
    converter.optimizations = [tf.lite.Optimize.DEFAULT]
    converter.target_spec.supported_types = [tf.float16]
    
    # Convert
    tflite_model = converter.convert()
    
    # Save
    with open(output_path, 'wb') as f:
        f.write(tflite_model)
    
    size_mb = len(tflite_model) / 1024 / 1024
    print(f"[SUCCESS] TFLite model saved to: {output_path}")
    print(f"[INFO] Model size: {size_mb:.2f} MB")


def fine_tune_model(model: keras.Model, train_gen, val_gen, epochs: int = 10, initial_epoch: int = 0, state_callback=None):
    """Fine-tune the model by unfreezing some base layers."""
    
    print("\n[INFO] Fine-tuning model...")
    if initial_epoch > 0:
        print(f"[INFO] Resuming fine-tuning from epoch {initial_epoch}")
    
    # Find the MobileNetV2 base model layer
    base_model = None
    for layer in model.layers:
        if hasattr(layer, 'layers') and len(layer.layers) > 10:
            base_model = layer
            break
    
    if base_model is None:
        print("[WARNING] Could not find base model for fine-tuning, skipping...")
        return None
    
    # Unfreeze the last 30 layers of the base model
    base_model.trainable = True
    
    # Freeze all layers except the last 30
    for layer in base_model.layers[:-30]:
        layer.trainable = False
    
    # Recompile with lower learning rate
    model.compile(
        optimizer=keras.optimizers.Adam(learning_rate=LEARNING_RATE / 10),
        loss='categorical_crossentropy',
        metrics=['accuracy', 'top_k_categorical_accuracy']
    )
    
    # Fine-tune
    history = model.fit(
        train_gen,
        validation_data=val_gen,
        epochs=epochs,
        initial_epoch=initial_epoch,
        callbacks=[
            keras.callbacks.EarlyStopping(
                monitor='val_loss',
                patience=5,
                restore_best_weights=True
            ),
            keras.callbacks.ReduceLROnPlateau(
                monitor='val_loss',
                factor=0.5,
                patience=3,
                min_lr=1e-7
            ),
            state_callback
        ]
    )
    
    return history


def main():
    parser = argparse.ArgumentParser(description="Train fruits-360 classifier")
    parser.add_argument(
        "--data_dir", 
        type=str, 
        required=True,
        help="Path to fruits-360 dataset directory (containing Training/ and Test/)"
    )
    parser.add_argument(
        "--epochs", 
        type=int, 
        default=20, 
        help="Number of training epochs for initial training"
    )
    parser.add_argument(
        "--fine_tune_epochs", 
        type=int, 
        default=10, 
        help="Number of epochs for fine-tuning"
    )
    parser.add_argument(
        "--output", 
        type=str, 
        default="../assets/models/fruits_classifier.tflite", 
        help="Output TFLite file path"
    )
    parser.add_argument(
        "--labels_output", 
        type=str, 
        default="../assets/models/fruits_labels.json", 
        help="Output JSON file for class labels"
    )
    parser.add_argument(
        "--resume", 
        action="store_true",
        help="Resume training from last checkpoint"
    )
    parser.add_argument(
        "--checkpoint_dir", 
        type=str, 
        default="checkpoints",
        help="Directory to save/load checkpoints"
    )
    
    args = parser.parse_args()
    
    # Verify dataset exists
    if not os.path.exists(args.data_dir):
        print(f"[ERROR] Dataset directory not found: {args.data_dir}")
        print("[INFO] Please provide the correct path to fruits-360 dataset")
        return
    
    print("=" * 70)
    print("FRUITS-360 CLASSIFIER TRAINING")
    print("=" * 70)
    print(f"Dataset: {args.data_dir}")
    print(f"Training epochs: {args.epochs}")
    print(f"Fine-tuning epochs: {args.fine_tune_epochs}")
    print(f"Output model: {args.output}")
    print("=" * 70)
    
    # Load dataset
    print("\n[INFO] Loading dataset...")
    train_gen, val_gen, test_gen = load_data(args.data_dir)
    
    num_classes = len(train_gen.class_indices)
    print(f"[INFO] Found {num_classes} classes")
    print(f"[INFO] Training samples: {train_gen.samples}")
    print(f"[INFO] Validation samples: {val_gen.samples}")
    print(f"[INFO] Test samples: {test_gen.samples}")
    
    # Save class labels
    labels_path = args.labels_output
    os.makedirs(os.path.dirname(labels_path), exist_ok=True)
    save_class_labels(train_gen.class_indices, labels_path)
    
    # Setup checkpoint directory
    checkpoint_dir = args.checkpoint_dir
    os.makedirs(checkpoint_dir, exist_ok=True)
    checkpoint_path = os.path.join(checkpoint_dir, "model_checkpoint.keras")
    training_state_path = os.path.join(checkpoint_dir, "training_state.json")
    
    # Check for existing checkpoint
    initial_epoch = 0
    phase = "initial"  # 'initial' or 'finetune'
    
    if args.resume and os.path.exists(checkpoint_path) and os.path.exists(training_state_path):
        print("\n[INFO] Resuming from checkpoint...")
        model = keras.models.load_model(checkpoint_path)
        with open(training_state_path, 'r') as f:
            state = json.load(f)
        initial_epoch = state.get('epoch', 0)
        phase = state.get('phase', 'initial')
        print(f"[INFO] Loaded checkpoint from epoch {initial_epoch}, phase: {phase}")
    else:
        # Create model
        print("\n[INFO] Creating MobileNetV2 model...")
        model = create_model(num_classes=num_classes)
    
    total_params = model.count_params()
    print(f"[INFO] Total parameters: {total_params:,}")
    
    # Custom callback to save training state
    class TrainingStateCallback(keras.callbacks.Callback):
        def __init__(self, state_path, checkpoint_path, phase):
            super().__init__()
            self.state_path = state_path
            self.checkpoint_path = checkpoint_path
            self.phase = phase
        
        def on_epoch_end(self, epoch, logs=None):
            # Save model checkpoint
            self.model.save(self.checkpoint_path)
            # Save training state
            state = {
                'epoch': epoch + 1,
                'phase': self.phase,
                'val_accuracy': float(logs.get('val_accuracy', 0)),
                'val_loss': float(logs.get('val_loss', 0))
            }
            with open(self.state_path, 'w') as f:
                json.dump(state, f, indent=2)
            print(f"\n[CHECKPOINT] Saved at epoch {epoch + 1}")
    
    # Skip initial training if resuming from fine-tune phase
    if phase == "finetune":
        print("\n[INFO] Skipping initial training, resuming fine-tuning...")
    else:
        # Initial training (frozen base)
        print(f"\n[INFO] Starting initial training for {args.epochs} epochs...")
        if initial_epoch > 0:
            print(f"[INFO] Resuming from epoch {initial_epoch}")
        print("[INFO] Base model layers are frozen")
    
    if phase != "finetune":
        history1 = model.fit(
            train_gen,
            validation_data=val_gen,
            epochs=args.epochs,
            initial_epoch=initial_epoch if phase == "initial" else 0,
            callbacks=[
                keras.callbacks.EarlyStopping(
                    monitor='val_loss',
                    patience=5,
                    restore_best_weights=True
                ),
                keras.callbacks.ReduceLROnPlateau(
                    monitor='val_loss',
                    factor=0.5,
                    patience=3,
                    min_lr=1e-7
                ),
                keras.callbacks.ModelCheckpoint(
                    'best_model_initial.keras',
                    monitor='val_accuracy',
                    save_best_only=True,
                    mode='max'
                ),
                TrainingStateCallback(training_state_path, checkpoint_path, "initial")
            ]
        )
        
        # Print initial training results
        final_train_acc = history1.history['accuracy'][-1]
        final_val_acc = history1.history['val_accuracy'][-1]
        print(f"\n[INFO] Initial Training - Train Accuracy: {final_train_acc:.2%}")
        print(f"[INFO] Initial Training - Val Accuracy: {final_val_acc:.2%}")
        
        # Update state for fine-tuning
        initial_epoch = 0
    
    # Fine-tuning
    if args.fine_tune_epochs > 0:
        finetune_state_callback = TrainingStateCallback(training_state_path, checkpoint_path, "finetune")
        finetune_initial_epoch = initial_epoch if phase == "finetune" else 0
        history2 = fine_tune_model(
            model, 
            train_gen, 
            val_gen, 
            epochs=args.fine_tune_epochs,
            initial_epoch=finetune_initial_epoch,
            state_callback=finetune_state_callback
        )
        
        final_train_acc = history2.history['accuracy'][-1]
        final_val_acc = history2.history['val_accuracy'][-1]
        print(f"\n[INFO] Fine-tuning - Train Accuracy: {final_train_acc:.2%}")
        print(f"[INFO] Fine-tuning - Val Accuracy: {final_val_acc:.2%}")
    
    # Evaluate on test set
    print("\n[INFO] Evaluating on test set...")
    test_loss, test_acc, test_top5 = model.evaluate(test_gen)
    print(f"[INFO] Test Accuracy: {test_acc:.2%}")
    print(f"[INFO] Test Top-5 Accuracy: {test_top5:.2%}")
    print(f"[INFO] Test Loss: {test_loss:.4f}")
    
    # Convert to TFLite
    print("\n[INFO] Converting to TFLite...")
    os.makedirs(os.path.dirname(args.output), exist_ok=True)
    convert_to_tflite(model, args.output)
    
    # Save training summary
    summary_path = args.output.replace('.tflite', '_training_summary.txt')
    with open(summary_path, 'w') as f:
        f.write("FRUITS-360 CLASSIFIER TRAINING SUMMARY\n")
        f.write("=" * 70 + "\n")
        f.write(f"Training Date: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")
        f.write(f"Dataset: {args.data_dir}\n")
        f.write(f"Number of Classes: {num_classes}\n")
        f.write(f"Training Samples: {train_gen.samples}\n")
        f.write(f"Validation Samples: {val_gen.samples}\n")
        f.write(f"Test Samples: {test_gen.samples}\n")
        f.write(f"Training Epochs: {args.epochs}\n")
        f.write(f"Fine-tuning Epochs: {args.fine_tune_epochs}\n")
        f.write(f"Test Accuracy: {test_acc:.2%}\n")
        f.write(f"Test Top-5 Accuracy: {test_top5:.2%}\n")
        f.write(f"Test Loss: {test_loss:.4f}\n")
        f.write(f"Model Output: {args.output}\n")
        f.write(f"Labels Output: {labels_path}\n")
    
    print(f"\n[SUCCESS] Training summary saved to: {summary_path}")
    print("\n" + "=" * 70)
    print("TRAINING COMPLETE!")
    print("=" * 70)
    print(f"Model: {args.output}")
    print(f"Labels: {labels_path}")
    print(f"Test Accuracy: {test_acc:.2%}")
    print("=" * 70)


if __name__ == "__main__":
    main()
