"""
Tomato Freshness Classifier Training Script
MobileNetV2 Transfer Learning for TFLite Deployment

Dataset: "Fresh and Stale Images of Fruits and Vegetables" from Kaggle
Download: https://www.kaggle.com/datasets/raghavrpotdar/fresh-and-stale-images-of-fruits-and-vegetables

Usage:
    python train_model.py --data_dir ./dataset --epochs 10

Output: tomato_classifier.tflite
"""

import os
import argparse
import numpy as np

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
CLASSES = ['Fresh', 'Stale']


def create_model(num_classes: int = 2) -> keras.Model:
    """Create MobileNetV2 model with custom classification head."""
    
    # Load pre-trained MobileNetV2 (without top layers)
    base_model = MobileNetV2(
        input_shape=(224, 224, 3),
        include_top=False,
        weights='imagenet'
    )
    
    # Freeze base model layers
    base_model.trainable = False
    
    # Build model
    model = keras.Sequential([
        # Input preprocessing
        layers.InputLayer(input_shape=(224, 224, 3)),
        layers.Rescaling(1./255),
        
        # Base model
        base_model,
        
        # Classification head
        layers.GlobalAveragePooling2D(),
        layers.Dropout(0.3),
        layers.Dense(128, activation='relu'),
        layers.Dropout(0.2),
        layers.Dense(num_classes, activation='softmax')
    ])
    
    model.compile(
        optimizer=keras.optimizers.Adam(learning_rate=0.001),
        loss='categorical_crossentropy',
        metrics=['accuracy']
    )
    
    return model


def load_data(data_dir: str):
    """Load training and validation data."""
    
    train_datagen = ImageDataGenerator(
        rescale=1./255,
        rotation_range=20,
        width_shift_range=0.2,
        height_shift_range=0.2,
        horizontal_flip=True,
        validation_split=0.2
    )
    
    train_generator = train_datagen.flow_from_directory(
        data_dir,
        target_size=IMG_SIZE,
        batch_size=BATCH_SIZE,
        class_mode='categorical',
        subset='training',
        classes=CLASSES
    )
    
    val_generator = train_datagen.flow_from_directory(
        data_dir,
        target_size=IMG_SIZE,
        batch_size=BATCH_SIZE,
        class_mode='categorical',
        subset='validation',
        classes=CLASSES
    )
    
    return train_generator, val_generator


def convert_to_tflite(model: keras.Model, output_path: str):
    """Convert Keras model to TFLite format."""
    
    # Convert to TFLite
    converter = tf.lite.TFLiteConverter.from_keras_model(model)
    converter.optimizations = [tf.lite.Optimize.DEFAULT]
    converter.target_spec.supported_types = [tf.float16]
    
    tflite_model = converter.convert()
    
    # Save
    with open(output_path, 'wb') as f:
        f.write(tflite_model)
    
    print(f"[SUCCESS] TFLite model saved to: {output_path}")
    print(f"[INFO] Model size: {len(tflite_model) / 1024 / 1024:.2f} MB")


def create_mock_model(output_path: str):
    """
    Create a minimal mock TFLite model for demo purposes.
    Use this when the full dataset isn't available.
    """
    print("[INFO] Creating mock TFLite model for demo...")
    
    # Simple model that just outputs softmax probabilities
    model = keras.Sequential([
        layers.InputLayer(input_shape=(224, 224, 3)),
        layers.Rescaling(1./255),
        layers.Conv2D(8, 3, activation='relu'),
        layers.GlobalAveragePooling2D(),
        layers.Dense(2, activation='softmax')
    ])
    
    model.compile(optimizer='adam', loss='categorical_crossentropy')
    
    # Convert to TFLite
    converter = tf.lite.TFLiteConverter.from_keras_model(model)
    tflite_model = converter.convert()
    
    with open(output_path, 'wb') as f:
        f.write(tflite_model)
    
    print(f"[SUCCESS] Mock TFLite model saved to: {output_path}")


def main():
    parser = argparse.ArgumentParser(description="Train tomato freshness classifier")
    parser.add_argument("--data_dir", type=str, help="Path to dataset directory")
    parser.add_argument("--epochs", type=int, default=10, help="Number of training epochs")
    parser.add_argument("--output", type=str, default="tomato_classifier.tflite", help="Output TFLite file")
    parser.add_argument("--mock", action="store_true", help="Create mock model for demo")
    
    args = parser.parse_args()
    
    if args.mock:
        create_mock_model(args.output)
        return
    
    if not args.data_dir or not os.path.exists(args.data_dir):
        print("[ERROR] Dataset directory not found!")
        print("[INFO] Download from: https://www.kaggle.com/datasets/raghavrpotdar/fresh-and-stale-images-of-fruits-and-vegetables")
        print("[INFO] Or run with --mock flag to create a demo model")
        return
    
    print("[INFO] Loading dataset...")
    train_gen, val_gen = load_data(args.data_dir)
    
    print("[INFO] Creating MobileNetV2 model...")
    model = create_model(num_classes=2)
    model.summary()
    
    print(f"[INFO] Training for {args.epochs} epochs...")
    history = model.fit(
        train_gen,
        validation_data=val_gen,
        epochs=args.epochs,
        callbacks=[
            keras.callbacks.EarlyStopping(patience=3, restore_best_weights=True),
            keras.callbacks.ReduceLROnPlateau(factor=0.5, patience=2)
        ]
    )
    
    final_acc = history.history['val_accuracy'][-1]
    print(f"[INFO] Final validation accuracy: {final_acc:.2%}")
    
    print("[INFO] Converting to TFLite...")
    convert_to_tflite(model, args.output)
    
    print("[DONE] Training complete!")


if __name__ == "__main__":
    main()
