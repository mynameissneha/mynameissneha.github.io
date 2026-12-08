---
title: "Deep Learning in NLP"
date: 2022-07-17
summary: "Notes from my dissertation research: how text is represented for neural networks, and how RNNs, seq2seq and attention fit together."
cover: "/images/projects/deep-learning-in-nlp/nn.png"
stack: ["NLP", "Neural networks"]
origin: "https://umritsneha.wordpress.com/2022/07/17/deep-learning-in-nlp/"
icon: "🧠"
---

## Overview

Colloquially, deep learning is defined as a sub-field of machine learning that uses multiple-layered neural networks in an attempt to simulate the behaviour of the human brain. Given a dataset consisting of pairs (x, f(x)), where x are called features and f(x) are the labels, machine learning is the process of learning a hypothesis h(x) that best approximates the unknown function f(x). The ability of making predictions f(x’) on new data points x’, such that f(x’) is as close as possible to its real label is known as generalisation. While machine learning is seamlessly used to overcome the limitations of a knowledge-based system, deep learning significantly reduces the need for feature processing thus being most frequently used in conversation modelling.

The application of deep learning to NLP has helped achieve remarkable results given the significant progress made in recent years. This was made possible with the use of artificial neural networks such as Convolutional Neural Networks (CNNs) and Recurrent Neural Networks (RNNs). A neural network can be subtly defined as an interconnected group of nodes separated into layers, that takes in an input data and translates it into the desired output, through a set of successive training and adjustments. The diagram below shows an example of a neuron with inputs x1 to xn, their corresponding weights w1 to wn, a bias b and the activation function f applied to the weighted sum of the inputs.

<figure>
<img src="/images/projects/deep-learning-in-nlp/nn.png" alt="Figure 5: Example of a neuron" loading="lazy" decoding="async" width="875" height="438" />
<figcaption>Figure 5: Example of a neuron</figcaption>
</figure>

The purpose of the activation function is to add non-linearity to the neural network. A neural network works just like a linear regression model if an activation function is not defined. The prediction accuracy of the latter is often dependent on the number of layers used and most importantly on the type of activation function used. There are different types of activation functions that can be used. Some of the most common ones are Sigmoid, Tanh, ReLU, and Softmax.

#### Multilayer Perceptron

MLP is an example of a feed-forward neural network used to solve problems such as pattern recognition and interpolation. Within a multilayer neural network, each node in a layer is connected to a node in the following layer thereby making a fully connected network as shown in the diagram. The first layer being the input layer takes in the data features. The last layer is the output layer and has one node assigned for each value of the network outputs.

<figure>
<img src="/images/projects/deep-learning-in-nlp/mlp.png" alt="Figure 6: Multilayer perceptron with inputs, hidden layers and outputs." loading="lazy" decoding="async" width="842" height="443" />
<figcaption>Figure 6: Multilayer perceptron with inputs, hidden layers and outputs.</figcaption>
</figure>

#### Convolutional Neural Network

Convolutional Neural Networks are defined as regularised versions of multilayer perceptrons that cater for overfitting. CNNs utilize layers with convolving filters that are applied to local features. Primarily constructed for computer vision, CNN models have demonstrated effective usage for NLP tasks including text classification, semantic parsing, information retrieval, and sentence modelling amongst others. In his research for multi-label classification problems, Chen Y. (2015), uses parallel CNN and deep CNN to show how they both outperform Support Vector Classifiers when predicting multi-relation candidates of questions. He further demonstrates how deep CNN which makes use of stacked convolutional layers perform better than parallel CNN thereby indicating the stronger semantic learning capabilities of the deep learning model when compared to a shallow network.

 Another paper focusing on semantic modelling of sentences using Dynamic Convolutional Neural Networks demonstrates how the model achieves exceptional performance by expressing sentences in terms of features that depends on n-grams. The neural network was trained in small batches using back-propagation and gradient descent optimizer. The accuracy of the prediction was compared against a set of baselines including the Naive Bayes classifier, Support Vector Machine and Recursive Neural Network and the DCNN classifier is observed to perform better than the baseline algorithms.

#### Recurrent Neural Network

Unlike CNNs, recurrent neural networks can operate over sequential data and predict sequential output. RNNs are able to take in information from prior inputs and use them to make more accurate predictions. This approach makes it desirable for chatbots as retaining context within a conversation is essential to provide meaningful responses. Their inputs and outputs can vary in length, thereby building different types of RNNs namely one-to-one, one-to-many, many-to-one and many-to-many. Another essential application of RNN is gap filling in language understanding, which allows the system to automatically extract the context from an incomplete sentence and use a set of arguments in fill in the empty slots. The diagram below shows a simplified representation of the recurrent neural network.

<figure>
<img src="/images/projects/deep-learning-in-nlp/rnn.png" alt="Figure 7: Simplified representation of recurrent neural networks" loading="lazy" decoding="async" width="703" height="262" />
<figcaption>Figure 7: Simplified representation of recurrent neural networks</figcaption>
</figure>

Given that RNNs share parameters across each layer of the network, the algorithm used for backpropagation differs from the traditional approach such that it needs to sum up errors at each time step. This gives rise to the vanishing gradient problem which causes the gradient to become smaller, thus updating the weight and parameters until they become insignificant.

#### Long Short Term Memory

Formally defined as an advanced RNN, Long Short Term Memory is a sequential network that allows information to persist. LSTM is a gated architecture that controls the flow of information in the network. A common LSTM unit consists of a cell, an input gate, an output gate. The input gate controls the information input at each time step while the output gate determines the value of the next hidden state. The forget gate chooses whether the information coming from the previous timestamp can be forgotten based on its relevancy. Su et al.(2017) designed a conversational agent using the LSTM network to extract semantic information in a single-turn talk with multiple sentences. While their system was trained using a chitchat dataset mainly aimed at supporting elderly people, it was seen to achieve a high accuracy of 79 percent.

#### Sequence to Sequence Model

In order to express problems with sequences whose length cannot be inferred, a sequence to sequence (Seq2Seq) model is used. The model can be divided into three components namely the encoder, the intermediate vector and the decoder. The encoder consists of a stack of recurrent units whereby each unit takes in an element of the input sequence along with information for that element and performs forward propagation. For instance, in a conversation model with question-answer pairs, the input sequence is a collection of all tokens from the question. Each word is represented as a vector xi, where i is the order of the word in the sentence. The hidden state hi is then computed.

The encoder vector is the final hidden state of the encoder component and it encompasses the information for all input elements to support the decoder in making accurate predictions. The decoder is also a stack of recurrent units whereby each unit predicts an output yt at time step t. Each unit takes in the hidden state from the previous unit and produces an output as well as its own hidden state. This model is beneficial as it can map sequences of distinctive lengths to each other. The diagram below shows a simplified representation of the encoder-decoder LSTM model.

<figure>
<img src="/images/projects/deep-learning-in-nlp/seq2seq.png" alt="Figure 8: Encoder decoder LSTM model" loading="lazy" decoding="async" width="1024" height="373" />
<figcaption>Figure 8: Encoder decoder LSTM model</figcaption>
</figure>

Vinyals et al. (2015) proposed a conversational agent that uses the sequence to sequence framework to predict the next sentence given an initial input such that their model requires limited hand-cratfed rules. Their model was trained on different datasets, and was further able to provide solutions to technical problems when trained on a domain-specific IT support corpus. However, one major downside of their proposed model included a lack of consistency.

## Implementation

Five steps are followed in order to implement each neural network including model definition, compiling the model, training, evaluation and making predictions.

### Defining a model

A model can either be defined with the Sequential API or the Functional API. The sequential model is more intuitive for simple architectures whereby each layer is defined in a linear manner. The functional model offers more flexibility such that each layer does not have to be attached in a sequential order, with the first layer being defined by the Input class.

Within the output layer of the neural network, an activation function is added. Whilst, numerous things like number of hidden layers, training methods and hyperparameter tuning are to be considered when building a model, choosing an activation function is one of the most essential parameter to consider to produce less erroneous results. Although there is no rule of thumb for the selection of an activation function, it is often task dependent and different activation functions demonstrates distinctive results depending on the type of system built. The softmax activation function is mostly used in the output layer of classification problems, while the ReLU function is also used in the hidden layer when calling the convolution class.

### Compiling a model

Once the model has been defined with its layers, it can be compiled with a specified loss function such as mean squared error for regression problems or cross-entropy for classification problems. Binary cross entropy is thus used for binary classification and categorical cross entropy is applied during multiclass classification. Metrics such as accuracy or precision or recall are further defined as they help evaluate the performance of the model. During compilation, an optimizer function which modifies the attributes of the neural network is also defined. Some common optimization functions include Stochastic Gradient Descent, RMSProp and Adam and they potentially affect the accuracy and speed of a deep learning model.

The gradient descent algorithm finds the values of a function’s parameter that minimises the cost function as far as possible. The SGD optimizer is a variant of Gradient Descent that tries to update the model’s parameters more frequently. Root Mean Square Propagation, RMSProp optimzer is a commonly used technique used to effectively average the gradients over successive mini-batches. This allows the weights to be finely calibrated which in turn regulates the vanishing gradient problem.

The Adaptive moment estimation, Adam optimizer is a stochastic optimzation technique that computes adaptive learning rates for each parameter. The results of the Adam optimizer are usually better than the others as it tends to have a faster computation time and require fewer parameters for tuning.

### Training

A model is usually trained such that it determines a difference between the predicted output and the target output. The neural network then applies this error to adjust its weights with respect to a learning rule. After a sufficient number of adjustments, the model training can be terminated based upon a certain criteria. The process of training a neural network such that it generalises well on unseen data is often challenging and time-consuming. This is because a model with too little capacity cannot learn the problem, whereas a complex model can lead to overfitting. The hypothesis is said to overfit if its performance on the training data is overoptimistic when compared to that on new data. In both cases, the model does not generalize very well.

A model is trained using a set number of epochs and batch size. Epoch can be defined as the number of times the model runs on the dataset while batch size denotes the number of samples to be taken for updating the hyperparameters.

### Evaluation

In order to evaluate a model, a test set is generated using sklearn’s split() function which takes in an array of features and their corresponding labels. The data is stratified using the labels such that both the test and train sets have similar proportion of distinctive labels. The accuracy score is then used to obtain a metric of the correct number of predictions over the total number of predictions.

### Prediction

After preprocessing the features and label encoder, they are respectively saved as pickle files which are then loaded during prediction. The saved model is also loaded. Using model.predict() the vectorised labels are obtained which are transformed into text.

The implemented application can be viewed [here](https://umritsneha.wordpress.com/2022/07/16/empathetic-conversational-agent/).

### References
