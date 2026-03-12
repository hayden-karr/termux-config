-- File: lua/config/luasnip/python/tensorflow.lua
-- or ~/.config/nvim/lua/config/luasnip/python/tensorflow.lua (adjust path as needed)

local ls = require("luasnip")
local s = ls.snippet
local sn = ls.snippet_node
local isn = ls.indent_snippet_node
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node
local c = ls.choice_node
local d = ls.dynamic_node
local fmt = require("luasnip.extras.fmt").fmt
local fmta = require("luasnip.extras.fmt").fmta
local rep = require("luasnip.extras").rep

return {
  -- TensorFlow Snippets for MLEs
  s("tf_import", {
    t({ "import tensorflow as tf", "print(f\"TensorFlow Version: {tf.__version__}\")" }),
    i(0)
  }),

  s("tf_check_gpu", fmt([[
gpus = tf.config.list_physical_devices('GPU')
if gpus:
    try:
        # Currently, memory growth needs to be the same across GPUs
        for gpu in gpus:
            tf.config.experimental.set_memory_growth(gpu, True)
        logical_gpus = tf.config.list_logical_devices('GPU')
        print(f"{{len(gpus)}} Physical GPUs, {{len(logical_gpus)}} Logical GPUs available.")
    except RuntimeError as e:
        # Memory growth must be set before GPUs have been initialized
        print(e)
else:
    print("No GPU detected. Running on CPU.")
{}
]], {
    i(0)
  })),

  s("tf_set_seed", fmt([[
try:
    tf.keras.utils.set_random_seed({})
    # Optional: Configure for deterministic operations when possible
    # tf.config.experimental.enable_op_determinism() # Might impact performance
    print("TensorFlow random seed set to {}.")
except AttributeError:
    # Fallback for older TensorFlow versions < 2.7 (?)
    tf.random.set_seed({})
    import numpy as np
    np.random.seed({})
    import random
    random.seed({})
    print("Legacy random seeds set to {}.")
{}
]], {
    i(1, "42"),
    rep(1),
    rep(1),
    rep(1),
    rep(1),
    rep(1),
    i(0)
  })),

  s("tf_data_from_numpy", {
    t("dataset = tf.data.Dataset.from_tensor_slices(("),
    i(1, "features_np"),
    t(", "),
    i(2, "labels_np"),
    t("))"),
    i(0)
  }),

  s("tf_data_image_folder", fmt([[
IMG_HEIGHT = {}
IMG_WIDTH = {}
BATCH_SIZE = {}
DATA_DIR = "{}"

train_ds = tf.keras.utils.image_dataset_from_directory(
    DATA_DIR,
    validation_split={},
    subset="training",
    seed={},
    image_size=(IMG_HEIGHT, IMG_WIDTH),
    batch_size=BATCH_SIZE
)

val_ds = tf.keras.utils.image_dataset_from_directory(
    DATA_DIR,
    validation_split={},
    subset="validation",
    seed={},
    image_size=(IMG_HEIGHT, IMG_WIDTH),
    batch_size=BATCH_SIZE
)

class_names = train_ds.class_names
print(f"Found classes: {{class_names}}")
{}
]], {
    i(1, "224"),
    i(2, "224"),
    i(3, "32"),
    i(4, "path/to/image/folder"),
    i(5, "0.2"),
    i(6, "123"),
    rep(5), -- Repeat validation_split
    rep(6), -- Repeat seed
    i(0)
  })),

  s("tf_data_preprocess", fmt([[
def preprocess_fn(feature, label):
    # Example: Normalize image data to [0, 1]
    feature = tf.cast(feature, tf.float32) / 255.0
    # Add other preprocessing steps here...
    return feature, label

AUTOTUNE = tf.data.AUTOTUNE
processed_ds = {}.map(preprocess_fn, num_parallel_calls=AUTOTUNE)
{}
]], {
    i(1, "original_dataset"),
    i(0)
  })),

  s("tf_data_optimize", fmt([[
BUFFER_SIZE = {} # For shuffling. Use dataset size if possible.
BATCH_SIZE = {}
AUTOTUNE = tf.data.AUTOTUNE

optimized_ds = {}
    .cache() # Cache data after first epoch (if dataset fits in memory)
    .shuffle(BUFFER_SIZE)
    .batch(BATCH_SIZE)
    .prefetch(buffer_size=AUTOTUNE) # Overlap data preprocessing and model execution

# For validation/test datasets, typically omit .shuffle()
# test_ds_optimized = test_ds.batch(BATCH_SIZE).cache().prefetch(buffer_size=AUTOTUNE)
{}
]], {
    i(1, "1000"),
    i(2, "32"),
    i(3, "processed_dataset"),
    i(0)
  })),

  s("tf_model_sequential", fmt([[
model = tf.keras.Sequential([
    tf.keras.layers.Input(shape=({},)), # e.g., (28, 28, 1)
    tf.keras.layers.Conv2D({}, kernel_size=({}), activation='{}'),
    tf.keras.layers.MaxPooling2D(pool_size=({})),
    tf.keras.layers.Flatten(),
    tf.keras.layers.Dense({}, activation='{}'),
    tf.keras.layers.Dropout({}),
    tf.keras.layers.Dense({}, activation='{}')
], name="{}")

model.summary()
{}
]], {
    i(1, "input_shape"),
    i(2, "32"),
    i(3, "3"),
    i(4, "relu"),
    i(5, "2"),
    i(6, "128"),
    rep(4), -- Repeat activation
    i(7, "0.5"),
    i(8, "num_classes"),
    i(9, "softmax"),
    i(10, "sequential_model"),
    i(0)
  })),

  s("tf_model_functional", fmt([[
inputs = tf.keras.Input(shape=({},), name="{}")
x = tf.keras.layers.Dense({}, activation="{}")(inputs)
x = tf.keras.layers.Dense({}, activation="{}")(x)
outputs = tf.keras.layers.Dense({}, activation="{}", name="{}")(x)

model = tf.keras.Model(inputs=inputs, outputs=outputs, name="{}")

model.summary()
# Optional: Plot model graph
# tf.keras.utils.plot_model(model, "{}.png", show_shapes=True)
{}
]], {
    i(1, "input_shape"),
    i(2, "input_layer"),
    i(3, "64"),
    i(4, "relu"),
    i(5, "128"),
    rep(4), -- Repeat activation
    i(6, "num_classes"),
    i(7, "softmax"),
    i(8, "output_layer"),
    i(9, "functional_model"),
    rep(9), -- Repeat model name
    i(0)
  })),

  s("tf_model_subclass", fmt([[
class {}(tf.keras.Model):
    def __init__(self, num_classes={}):
        super({}, self).__init__()
        self.dense1 = tf.keras.layers.Dense({}, activation='{}')
        self.dropout = tf.keras.layers.Dropout({})
        self.dense2 = tf.keras.layers.Dense(num_classes, activation='{}')

    def call(self, inputs, training=False):
        x = self.dense1(inputs)
        if training:
            x = self.dropout(x, training=training)
        return self.dense2(x)

model = {}(num_classes={})
# Build the model by calling it on sample input or specifying input shape
# model.build(input_shape=(None, {})) or model(tf.keras.Input(shape=({},)))
# model.summary() # Call summary after building
{}
]], {
    i(1, "MyCustomModel"),
    i(2, "10"),
    rep(1), -- Repeat class name
    i(3, "64"),
    i(4, "relu"),
    i(5, "0.3"),
    i(6, "softmax"),
    rep(1), -- Repeat class name
    rep(2), -- Repeat num_classes
    i(7, "input_dim"),
    rep(7), -- Repeat input_dim
    i(0)
  })),

  s("tf_compile_adam", fmt([[
learning_rate = {}
optimizer = tf.keras.optimizers.Adam(learning_rate=learning_rate)

{}.compile(
    optimizer=optimizer,
    loss='{}', -- sparse_categorical_crossentropy, categorical_crossentropy, binary_crossentropy, MeanSquaredError()
    metrics=['{}'] -- accuracy, MeanAbsoluteError()
)

print("Model compiled with Adam optimizer.")
{}
]], {
    i(1, "0.001"),
    i(2, "model"),
    c(3,
      { t("sparse_categorical_crossentropy"), t("categorical_crossentropy"), t("binary_crossentropy"), t(
      "tf.keras.losses.MeanSquaredError()") }),
    c(4, { t("accuracy"), t("tf.keras.metrics.MeanAbsoluteError()") }),
    i(0)
  })),

  s("tf_compile_generic", fmt([[
# --- Choose Optimizer ---
# optimizer = tf.keras.optimizers.Adam(learning_rate={})
# optimizer = tf.keras.optimizers.SGD(learning_rate={}, momentum=0.9)
# optimizer = tf.keras.optimizers.RMSprop(learning_rate={})
optimizer = '{}' # Or use string identifier

# --- Choose Loss ---
# loss_fn = tf.keras.losses.SparseCategoricalCrossentropy(from_logits={})
# loss_fn = tf.keras.losses.BinaryCrossentropy(from_logits={})
# loss_fn = tf.keras.losses.MeanSquaredError()
loss_fn = '{}' # Or use string identifier

# --- Choose Metrics ---
# metrics_list = [tf.keras.metrics.Accuracy(), tf.keras.metrics.Precision(), tf.keras.metrics.Recall()]
metrics_list = ['{}'] # Or use string identifier(s)

{}.compile(
    optimizer=optimizer,
    loss=loss_fn,
    metrics=metrics_list
)

print(f"Model compiled with optimizer: {{optimizer}}, loss: {{loss_fn}}, metrics: {{metrics_list}}")
{}
]], {
    i(1, "0.001"),
    i(2, "0.01"),
    rep(1), -- Repeat default LR for RMSprop placeholder comment
    i(3, "adam"),
    i(4, "False"),
    rep(4), -- Repeat from_logits placeholder comment
    i(5, "sparse_categorical_crossentropy"),
    i(6, "accuracy"),
    i(7, "model"),
    i(0)
  })),

  s("tf_fit", fmt([[
EPOCHS = {}
BATCH_SIZE = {}

history = {}.fit(
    {},
    epochs=EPOCHS,
    validation_data={},
    # batch_size=BATCH_SIZE, # Often inferred from dataset
    # verbose={} # 0 = silent, 1 = progress bar, 2 = one line per epoch
)

print("Training finished.")
# Optional: Access training history
# print(history.history.keys())
# train_loss = history.history['loss']
# val_accuracy = history.history['val_accuracy']
{}
]], {
    i(1, "10"),
    i(2, "32"),
    i(3, "model"),
    i(4, "train_dataset"),
    i(5, "validation_dataset"),
    i(6, "1"),
    i(0)
  })),

  s("tf_callback_tensorboard", fmt([[
import datetime
log_dir = "logs/fit/" + datetime.datetime.now().strftime("%Y%m%d-%H%M%S")
tensorboard_callback = tf.keras.callbacks.TensorBoard(log_dir=log_dir, histogram_freq=1)
{}
]], {
    i(0)
  })),

  s("tf_callback_checkpoint", fmt([[
checkpoint_filepath = '{}'
model_checkpoint_callback = tf.keras.callbacks.ModelCheckpoint(
    filepath=checkpoint_filepath,
    monitor='{}',
    mode='{}', -- 'min' for loss/error, 'max' for accuracy
    save_best_only={}, -- Only save the best model
    # save_weights_only={}, # Save entire model or only weights
    verbose=1
)
{}
]], {
    i(1, './checkpoints/model_epoch_{epoch:02d}-val_loss_{val_loss:.2f}.keras'),
    i(2, "val_loss"),
    c(3, { t("min"), t("max") }),
    i(4, "True"),
    i(5, "False"),
    i(0)
  })),

  s("tf_callback_earlystopping", fmt([[
early_stopping_callback = tf.keras.callbacks.EarlyStopping(
    monitor='{}',
    patience={}, -- Number of epochs with no improvement after which training will be stopped
    mode='{}', -- 'min' for loss/error, 'max' for accuracy
    restore_best_weights={}, -- Restore model weights from the epoch with the best value
    verbose=1
)
{}
]], {
    i(1, "val_loss"),
    i(2, "5"),
    c(3, { t("min"), t("max") }),
    i(4, "True"),
    i(0)
  })),

  s("tf_fit_callbacks", fmt([[
EPOCHS = {} -- Usually higher with early stopping

-- Define callbacks (use snippets tf_callback_* to generate these)
tensorboard_callback = {}
model_checkpoint_callback = {}
early_stopping_callback = {}

callbacks_list = [
    tensorboard_callback,
    model_checkpoint_callback,
    early_stopping_callback
]

history = {}.fit(
    {},
    epochs=EPOCHS,
    validation_data={},
    callbacks=callbacks_list,
    # verbose=1
)

print("Training with callbacks finished.")
{}
]], {
    i(1, "50"),
    i(2, "tensorboard_callback_instance"),
    i(3, "model_checkpoint_instance"),
    i(4, "early_stopping_instance"),
    i(5, "model"),
    i(6, "train_dataset"),
    i(7, "validation_dataset"),
    i(0)
  })),

  s("tf_evaluate", fmt([[
loss, {} = {}.evaluate({}, verbose={})
print(f"Test Loss: {{loss:.4f}}")
print(f"Test {}: {{{}:.4f}}")
{}
]], {
    i(1, "metric_name"),
    i(2, "model"),
    i(3, "test_dataset"),
    i(4, "0"),
    i(5, "Metric Name (e.g., Accuracy)"),
    rep(1), -- metric name variable
    i(0)
  })),

  s("tf_predict", fmt([[
predictions = {}.predict({})
# Process predictions (e.g., get class labels)
# predicted_classes = tf.argmax(predictions, axis=1)
print(f"Predictions shape: {{predictions.shape}}")
{}
]], {
    i(1, "model"),
    i(2, "input_data_or_dataset"),
    i(0)
  })),

  s("tf_save_model", fmt([[
model_save_path = "{}"
{}.save(model_save_path)
print(f"Model saved to {{model_save_path}}")
{}
]], {
    i(1, "my_model.keras"),
    i(2, "model"),
    i(0)
  })),

  s("tf_load_model", fmt([[
model_load_path = "{}"
loaded_model = tf.keras.models.load_model(
    model_load_path,
    # custom_objects={{'{}': {}}} # If using custom components
)
print(f"Model loaded from {{model_load_path}}")
loaded_model.summary()
{}
]], {
    i(1, "my_model.keras"),
    i(2, "CustomLayerName"),
    i(3, "CustomLayerClass"),
    i(0)
  })),

  s("tf_save_savedmodel", fmt([[
model_save_dir = "{}"
{}.save(model_save_dir, save_format='tf') # Explicitly use SavedModel format
print(f"Model saved in SavedModel format to {{model_save_dir}}")
{}
]], {
    i(1, "my_saved_model_directory"),
    i(2, "model"),
    i(0)
  })),

  s("tf_custom_layer", fmt([[
class {}(tf.keras.layers.Layer):
    def __init__(self, units={}, **kwargs):
        super({}, self).__init__(**kwargs)
        self.units = units

    def build(self, input_shape):
        self.kernel = self.add_weight(
            shape=(input_shape[-1], self.units),
            initializer="{}",
            name='kernel'
        )
        self.bias = self.add_weight(
            shape=(self.units,), initializer="{}", name='bias'
        )
        # Ensure the build method is called by setting built=True
        self.built = True

    def call(self, inputs):
        # Define the layer's forward pass logic
        return tf.matmul(inputs, self.kernel) + self.bias

    def get_config(self): # Needed for saving/loading
        config = super({}, self).get_config()
        config.update({{"units": self.units}})
        return config
{}
]], {
    i(1, "MyCustomLayer"),
    i(2, "32"),
    rep(1), -- Class name
    i(3, "glorot_uniform"),
    i(4, "zeros"),
    rep(1), -- Class name
    i(0)
  })),

  s("tf_custom_loss", fmt([[
def {}(y_true, y_pred):
    # Ensure inputs are tensors
    y_true = tf.cast(y_true, dtype=y_pred.dtype)
    # Example: Weighted mean squared error
    # error = y_true - y_pred
    # weight = tf.where(y_true > {}, {}, {}) # Example weighting
    # weighted_squared_error = tf.square(error) * weight
    # return tf.reduce_mean(weighted_squared_error, axis=-1)
    squared_difference = tf.square(y_true - y_pred)
    return tf.reduce_mean(squared_difference, axis=-1)  # Note the reduction

# To use in compile:
# model.compile(optimizer='adam', loss={})
{}
]], {
    i(1, "my_custom_loss"),
    i(2, "threshold"),
    i(3, "high_weight"),
    i(4, "low_weight"),
    rep(1), -- function name
    i(0)
  })),

  s("tf_custom_metric", fmt([[
class {}(tf.keras.metrics.Metric):
    def __init__(self, name='{}', **kwargs):
        super({}, self).__init__(name=name, **kwargs)
        # State variables needed to compute the metric
        self.total = self.add_weight(name='total', initializer='zeros')
        self.count = self.add_weight(name='count', initializer='zeros', dtype=tf.int32)

    def update_state(self, y_true, y_pred, sample_weight=None):
        y_true = tf.cast(y_true, dtype=tf.float32)
        y_pred = tf.cast(y_pred, dtype=tf.float32)
        # Update state variables based on the current batch
        # Example: Calculate sum of absolute differences
        values = tf.abs(y_true - y_pred)
        batch_sum = tf.reduce_sum(values)
        self.total.assign_add(batch_sum)
        num_samples = tf.shape(y_true)[0]
        self.count.assign_add(num_samples)

    def result(self):
        # Compute the final metric value from state variables
        # Example: Mean Absolute Error
        return self.total / tf.cast(self.count, tf.float32)

    def reset_state(self):
        # Reset state variables at the start of each epoch
        self.total.assign(0.0)
        self.count.assign(0)

# To use in compile:
# model.compile(..., metrics=[{}()])
{}
]], {
    i(1, "MyCustomMetric"),
    i(2, "my_custom_metric"),
    rep(1), -- Class name
    rep(1), -- Class name
    i(0)
  })),

  -- More Advanced TensorFlow Snippets
  s("tf_data_read_tfrecord", fmt([[
def _parse_tfrecord_fn(example_proto):
    # Define features expected in the TFRecord
    # Adjust types (tf.float32, tf.int64, tf.string) and shapes
    feature_description = {{
        '{}': tf.io.FixedLenFeature([], tf.{}),
        '{}': tf.io.FixedLenFeature([], tf.string),
        '{}': tf.io.FixedLenFeature([], tf.{}),
    }}
    parsed_features = tf.io.parse_single_example(example_proto, feature_description)

    # --- Preprocess parsed features ---
    # Example: Decode and resize image
    image = tf.io.decode_image(parsed_features['{}'], channels={})
    image = tf.image.resize(image, [{}, {}])
    image = tf.cast(image, tf.float32) / 255.0

    label = parsed_features['{}']
    # Process other features...
    feature = parsed_features['{}']

    return (image, feature), label # Example: return tuple of features, and label

TFRECORD_FILES = tf.io.gfile.glob("{}")
ignore_order = tf.data.Options()
ignore_order.experimental_deterministic = False # Disable order for performance

raw_dataset = tf.data.TFRecordDataset(TFRECORD_FILES, num_parallel_reads=tf.data.AUTOTUNE)
raw_dataset = raw_dataset.with_options(ignore_order)

parsed_dataset = raw_dataset.map(_parse_tfrecord_fn, num_parallel_calls=tf.data.AUTOTUNE)

# Apply standard optimizations (shuffle, batch, prefetch - use tf_data_optimize snippet)
# optimized_dataset = parsed_dataset.cache().shuffle(...).batch(...).prefetch(...)
{}
]], {
    i(1, "feature_key"),
    i(2, "string"),
    i(3, "image_raw"),
    i(4, "label_key"),
    i(5, "int64"),
    rep(3), -- image_raw key
    i(6, "3"),
    i(7, "224"),
    rep(7), -- image size W
    rep(4), -- label_key
    rep(1), -- feature_key
    i(8, "path/to/your/*.tfrecord"),
    i(0)
  })),

  s("tf_data_py_function", fmt([[
import numpy as np -- Needed for .numpy() and astype

def {}(tensor_arg1, tensor_arg2):
    # WARNING: Using py_function can hurt performance and break graph export.
    # Use only when TensorFlow operations are insufficient.
    arg1 = tensor_arg1.numpy() # Convert tensor to numpy for Python processing
    arg2 = tensor_arg2.numpy()
    # ... perform complex Python operations ...
    result = arg1 + arg2 # Example
    return result.astype({}) # Ensure correct return type

def tf_wrapper(tensor_arg1, tensor_arg2):
    # Wrap the python function specifying input and output types
    [output] = tf.py_function(
        func={},
        inp=[tensor_arg1, tensor_arg2],
        Tout=[tf.{}] # Specify TensorFlow output type(s)
    )
    # Potentially set shape if known, otherwise shape might be lost
    # output.set_shape(...)
    return output

# Example usage within a dataset map
# processed_ds = original_ds.map(lambda f1, f2, l: (tf_wrapper(f1, f2), l))
{}
]], {
    i(1, "my_complex_python_logic"),
    i(2, "np.float32"),
    rep(1), -- Function name
    i(3, "float32"),
    i(0)
  })),

  s("tf_custom_train_loop", fmt([[
import time -- Needed for timing epochs

-- Define Model, Optimizer, Loss (use tf_model_*, tf_compile_* snippets)
model = {}
optimizer = {}
loss_fn = {}

-- Metrics (optional, need state management)
train_loss_metric = tf.keras.metrics.Mean(name='train_loss')
train_accuracy_metric = tf.keras.metrics.{}(name='train_accuracy')

@tf.function -- Compile step into a graph for performance
def train_step(features, labels):
    with tf.GradientTape() as tape:
        predictions = model(features, training=True)
        loss = loss_fn(labels, predictions)
        # Add regularization losses if any
        # loss += tf.reduce_sum(model.losses)

    gradients = tape.gradient(loss, model.trainable_variables)
    optimizer.apply_gradients(zip(gradients, model.trainable_variables))

    -- Update metrics
    train_loss_metric.update_state(loss)
    train_accuracy_metric.update_state(labels, predictions)
    return loss

-- --- Training Loop ---
EPOCHS = {}
for epoch in range(EPOCHS):
    print(f"\\nStart of epoch {{epoch+1}}")
    start_time = time.time()

    -- Reset metrics at the start of each epoch
    train_loss_metric.reset_state()
    train_accuracy_metric.reset_state()

    for step, (x_batch_train, y_batch_train) in enumerate({}):
        loss_value = train_step(x_batch_train, y_batch_train)
        # Log every N batches
        if step % {} == 0:
            print(f"Training loss (for one batch) at step {{step}}: {{float(loss_value):.4f}}")
            print(f"Seen so far: {{(step + 1) * {}}} samples")

    -- Display metrics at the end of each epoch
    epoch_loss = train_loss_metric.result()
    epoch_accuracy = train_accuracy_metric.result()
    print(f"Epoch {{epoch+1}} Loss: {{epoch_loss:.4f}} Accuracy: {{epoch_accuracy:.4f}}")

    -- Optional: Run validation loop here...

    print(f"Time taken: {{time.time() - start_time:.2f}}s")
{}
]], {
    i(1, "your_model_instance"),
    i(2, "your_optimizer_instance"),
    i(3, "your_loss_instance_or_function"),
    i(4, "SparseCategoricalAccuracy"),
    i(5, "10"),
    i(6, "train_dataset"),
    i(7, "100"),
    i(8, "BATCH_SIZE"), -- Assumes BATCH_SIZE variable exists
    i(0)
  })),

  s("tf_distribute_mirrored", fmt([[
-- 1. Create the Strategy
strategy = tf.distribute.MirroredStrategy() -- Uses all visible GPUs
# strategy = tf.distribute.MirroredStrategy(devices=["/gpu:0", "/gpu:1"]) # Specify devices
print(f'Number of devices: {{strategy.num_replicas_in_sync}}')

-- 2. Move Dataset creation and Model building/compilation INSIDE strategy.scope()
BATCH_SIZE_PER_REPLICA = {}
GLOBAL_BATCH_SIZE = BATCH_SIZE_PER_REPLICA * strategy.num_replicas_in_sync

-- Create dataset (make sure batch size is global)
# train_dataset = ... .batch(GLOBAL_BATCH_SIZE).prefetch(...)
# dist_train_dataset = strategy.experimental_distribute_dataset(train_dataset)
dist_train_dataset = strategy.experimental_distribute_dataset({}.batch(GLOBAL_BATCH_SIZE).prefetch(tf.data.AUTOTUNE))
dist_val_dataset = strategy.experimental_distribute_dataset({}.batch(GLOBAL_BATCH_SIZE).prefetch(tf.data.AUTOTUNE))

with strategy.scope():
    -- Model building (use tf_model_* snippets)
    model = {}({})

    -- Optimizer (Adam example)
    optimizer = tf.keras.optimizers.Adam(learning_rate={})

    -- Loss function
    loss_object = tf.keras.losses.{}(
        from_logits=True, -- Recommended with distributed training
        reduction=tf.keras.losses.Reduction.NONE -- Compute loss per example, average later
    )
    def compute_loss(labels, predictions):
        per_example_loss = loss_object(labels, predictions)
        -- Average loss across the global batch
        return tf.nn.compute_average_loss(per_example_loss, global_batch_size=GLOBAL_BATCH_SIZE)

    -- Metrics
    train_accuracy = tf.keras.metrics.SparseCategoricalAccuracy(name='train_accuracy')
    # ... other metrics ...

    -- Compile (optional if using custom loop, but needed for model.fit)
    model.compile(optimizer=optimizer, loss=compute_loss, metrics=[train_accuracy])

-- 3. Train the model (using model.fit or custom loop)
# model.fit(dist_train_dataset, epochs={}, validation_data=dist_val_dataset)
# OR implement custom training loop using strategy.run() for the train step

{}
]], {
    i(1, "64"),
    i(2, "train_dataset_before_batching"),
    i(3, "val_dataset_before_batching"),
    i(4, "build_your_model_function"),
    i(5, "# model args"),
    i(6, "0.001"),
    i(7, "SparseCategoricalCrossentropy"),
    i(8, "10"),
    i(0)
  })),

  s("tf_transfer_learning", fmt([[
IMG_SHAPE = ({}, {}, 3)
NUM_CLASSES = {}

-- 1. Load Base Model (e.g., MobileNetV2 from tf.keras.applications)
base_model = tf.keras.applications.{}(
    input_shape=IMG_SHAPE,
    include_top=False, -- Exclude the final classification layer
    weights='{}' -- Load pre-trained weights
)

-- 2. Freeze the Base Model Layers
base_model.trainable = False

-- 3. Create New Model Head
inputs = tf.keras.Input(shape=IMG_SHAPE)
# Optional: Add data augmentation layer
# data_augmentation = tf.keras.Sequential([
#    tf.keras.layers.RandomFlip('horizontal'),
#    tf.keras.layers.RandomRotation(0.1),
# ], name="data_augmentation")
# x = data_augmentation(inputs)
x = inputs

# Optional: Apply base model's preprocessing function if needed
# x = tf.keras.applications.{}.preprocess_input(x)

x = base_model(x, training=False) -- Run base model in inference mode
x = tf.keras.layers.GlobalAveragePooling2D()(x)
x = tf.keras.layers.Dropout({})(x)
outputs = tf.keras.layers.Dense(NUM_CLASSES, activation='{}')(x)

model = tf.keras.Model(inputs, outputs)

-- 4. Compile the Model (Feature Extraction Phase)
model.compile(
    optimizer=tf.keras.optimizers.Adam(learning_rate={}),
    loss='{}',
    metrics=['accuracy']
)
model.summary()

-- 5. Train the head (feature extraction)
initial_epochs = {}
# history_feature_extraction = model.fit({}, epochs=initial_epochs, validation_data={})

-- --- Optional: Fine-tuning ---
-- 6. Unfreeze some layers of the base model
# base_model.trainable = True
# fine_tune_at = {} -- Example: Unfreeze layers from this index onwards
# print(f"Number of layers in the base model: {{len(base_model.layers)}}")
# for layer in base_model.layers[:fine_tune_at]:
#     layer.trainable = False

-- 7. Re-compile with a lower learning rate for fine-tuning
# model.compile(
#     optimizer=tf.keras.optimizers.Adam(learning_rate={}/10), -- Lower LR
#     loss='{}',
#     metrics=['accuracy']
# )
# model.summary()
# print(f"Trainable variables after unfreezing: {{len(model.trainable_variables)}}")

-- 8. Continue training (fine-tuning)
# fine_tune_epochs = {}
# total_epochs = initial_epochs + fine_tune_epochs
# history_fine_tuning = model.fit({},
#                               epochs=total_epochs,
#                               initial_epoch=history_feature_extraction.epoch[-1],
#                               validation_data={})
{}
]], {
    i(1, "224"), rep(1), -- Img Height, Width
    i(2, "10"),
    i(3, "MobileNetV2"),
    i(4, "imagenet"),
    rep(3), -- base model name for preprocess placeholder comment
    i(5, "0.2"),
    i(6, "softmax"),
    i(7, "0.001"),
    i(8, "sparse_categorical_crossentropy"),
    i(9, "10"), -- initial epochs
    i(10, "train_ds"),
    i(11, "val_ds"),
    i(12, "100"), -- fine_tune_at layer index placeholder comment
    rep(7),       -- learning rate placeholder comment
    rep(8),       -- loss placeholder comment
    i(13, "10"),  -- fine tune epochs placeholder comment
    rep(10),      -- train_ds placeholder comment
    rep(11),      -- val_ds placeholder comment
    i(0)
  })),

  s("tf_lr_schedule", fmt([[
boundaries = [{}, {}] -- Step boundaries
values = [{}, {}, {}] -- LR values for intervals [0, b1), [b1, b2), [b2, inf)

learning_rate_schedule = tf.keras.optimizers.schedules.PiecewiseConstantDecay(
    boundaries, values
)

-- Use in optimizer:
# optimizer = tf.keras.optimizers.Adam(learning_rate=learning_rate_schedule)
{}
]], {
    i(1, "10000"), i(2, "20000"),
    i(3, "0.01"), i(4, "0.001"), i(5, "0.0001"),
    i(0)
  })),

  s("tf_callback_reducelr", fmt([[
reduce_lr_callback = tf.keras.callbacks.ReduceLROnPlateau(
    monitor='{}',
    factor={}, -- Factor by which the learning rate will be reduced. new_lr = lr * factor
    patience={}, -- Number of epochs with no improvement after which learning rate will be reduced.
    mode='{}', -- 'min' for loss/error, 'max' for accuracy
    min_lr={}, -- Lower bound on the learning rate.
    verbose=1
)
-- Add to callbacks list in model.fit()
{}
]], {
    i(1, "val_loss"),
    i(2, "0.2"),
    i(3, "5"),
    c(4, { t("min"), t("max") }),
    i(5, "1e-6"),
    i(0)
  })),

  s("tf_export_serving_signature", fmt([[
class ExportModel(tf.Module):
    def __init__(self, model):
        super().__init__()
        self.model = model

    @tf.function(input_signature=[tf.TensorSpec(shape=[None, {}, {}, {}], dtype=tf.{})])
    def __call__(self, inputs):
        -- Define the forward pass for serving (might include preprocessing)
        # preprocessed_input = preprocess_serving(inputs)
        predictions = self.model(inputs, training=False)
        # Optional: Apply post-processing (e.g., applying softmax if model outputs logits)
        # probabilities = tf.nn.softmax(predictions)
        return {{'{}': predictions}}

-- Instantiate the export module
export_module = ExportModel({})

-- Save with the defined signature
export_dir = "{}" -- Use version number subdirectory
tf.saved_model.save(
    export_module,
    export_dir,
    signatures={{'serving_default': export_module.__call__}}
)
print(f"Model exported with serving signature to: {{export_dir}}")
{}
]], {
    i(1, "H"), rep(1), -- W
    i(2, "C"),
    i(3, "float32"),
    i(4, "output_key"),
    i(5, "your_trained_model"),
    i(6, "path/to/export/model/1"),
    i(0)
  })),

  s("tf_hub_load", fmt([[
import tensorflow_hub as hub

hub_url = "{}" -- Example TF Hub URL
feature_extractor_layer = hub.KerasLayer(
    hub_url,
    input_shape=({}, {}, 3),
    trainable={} -- Set to True for fine-tuning
)

-- Use the layer in a Keras model
num_classes = {}
model = tf.keras.Sequential([
    feature_extractor_layer,
    tf.keras.layers.Dropout({}),
    tf.keras.layers.Dense(num_classes, activation='{}')
])

model.build([None, {}, {}, 3]) -- Build model
model.summary()

-- Compile and train as usual
# model.compile(...)
# model.fit(...)
{}
]], {
    i(1, "https://tfhub.dev/google/imagenet/mobilenet_v2_100_224/feature_vector/5"),
    i(2, "224"), rep(2), -- W
    i(3, "False"),
    i(4, "10"),
    i(5, "0.2"),
    i(6, "softmax"),
    rep(2), rep(2), -- H, W for build
    i(0)
  })),

  s("tf_callback_profiler", fmt([[
import datetime -- Needed for timestamped log dir

log_dir = "{}" + datetime.datetime.now().strftime("%Y%m%d-%H%M%S")
profiler_callback = tf.keras.callbacks.TensorBoard(
    log_dir=log_dir,
    profile_batch='{}' -- Profile batches (inclusive). Range '100-200' or single int e.g., '100'.
    # profile_batch=(100, 200) # Alternative tuple syntax
)
-- Add to callbacks list in model.fit()
-- Then view profile in TensorBoard
{}
]], {
    i(1, "logs/profile/"),
    i(2, "100-200"),
    i(0)
  })),

  -- CFR Specific Snippets
  s("tf_cfr_regret_update", fmt([[
# Assuming counterfactual_values shape: [batch_size, num_actions]
# Assuming node_reach_prob shape: [batch_size, 1]
# Assuming opponent_reach_prob shape: [batch_size, 1]
# Assuming current_strategy shape: [batch_size, num_actions]

node_value = tf.reduce_sum(current_strategy * counterfactual_values, axis=1, keepdims=True)
action_regrets = counterfactual_values - node_value

# Regret for node = opponent_reach_prob * action_regrets
instantaneous_regret = opponent_reach_prob * action_regrets

# Accumulate regret (assuming cumulative_regret is tracked elsewhere)
# cumulative_regret = cumulative_regret + instantaneous_regret
updated_cumulative_regret = {}.assign_add(instantaneous_regret)
{}
]], {
    i(1, "cumulative_regret_variable"),
    i(0)
  })),

  s("tf_cfr_strategy_update", fmt([[
# Assuming cumulative_regret shape: [batch_size, num_actions]

positive_cumulative_regret = tf.maximum(0.0, {})
regret_sum = tf.reduce_sum(positive_cumulative_regret, axis=1, keepdims=True)

# Avoid division by zero if all regrets are non-positive -> uniform strategy
num_actions = tf.shape(cumulative_regret)[1]
uniform_strategy = tf.ones_like(cumulative_regret) / tf.cast(num_actions, dtype=tf.float32)

new_strategy = tf.where(
    regret_sum > 0,
    positive_cumulative_regret / regret_sum,
    uniform_strategy
)

# Update the strategy profile (assuming strategy_profile is tracked elsewhere)
# strategy_profile = strategy_profile + (player_reach_prob * new_strategy)
# updated_strategy_profile = {}.assign_add({} * new_strategy)
{}
]], {
    i(1, "cumulative_regret"),
    i(2, "strategy_profile_variable"),
    i(3, "player_reach_prob"),
    i(0)
  })),

  s("tf_cfr_deep_cfr_net", fmt([[
def build_deep_cfr_network(input_shape, output_units, network_type='{}'): -- 'value' or 'policy'
    -- Input typically represents game state/history/information set
    inputs = tf.keras.Input(shape=input_shape, name='info_set_input')

    -- Example dense layers
    x = tf.keras.layers.Dense({}, activation='relu')(inputs)
    x = tf.keras.layers.Dense({}, activation='relu')(x)

    if network_type == 'value':
        -- Output estimated counterfactual values for each action
        outputs = tf.keras.layers.Dense(output_units, activation='linear', name='cf_values')(x)
    elif network_type == 'policy':
        -- Output logits or probabilities for the strategy
        outputs = tf.keras.layers.Dense(output_units, activation='softmax', name='strategy_probs')(x)
    else:
        raise ValueError("network_type must be 'value' or 'policy'")

    model = tf.keras.Model(inputs=inputs, outputs=outputs, name=f'deep_cfr_{{network_type}}_net')
    return model

-- Example usage:
# value_net = build_deep_cfr_network(({},), {}, '{}')
# value_net.summary()
{}
]], {
    c(1, { t("value"), t("policy") }),
    i(2, "256"),
    i(3, "128"),
    i(4, "info_set_dim"),
    i(5, "num_actions"),
    rep(1), -- Network type for example usage placeholder comment
    i(0)
  })),
}
