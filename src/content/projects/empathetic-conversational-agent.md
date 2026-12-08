---
title: "Empathetic Chatbot"
date: 2022-07-16
summary: "My final-year dissertation: a chatbot that recognises emotion with a CNN-LSTM and generates empathetic replies with seq2seq."
cover: "/images/projects/empathetic-conversational-agent/empathy1.png"
stack: ["Python", "TensorFlow", "Keras", "NLTK", "Flask"]
origin: "https://umritsneha.wordpress.com/2022/07/16/empathetic-conversational-agent/"
icon: "💬"
---

**Project Title: Engaging in Empathetic Conversations Using Deep Learning**

<figure>
<img src="/images/projects/empathetic-conversational-agent/empathy1.png" alt="Figure 1: Avatar representation of a virtual conversational agent" loading="lazy" decoding="async" width="1024" height="409" />
<figcaption>Figure 1: Avatar representation of a virtual conversational agent</figcaption>
</figure>

## Overview

The creation of high-quality natural language responses for dialogue systems remain a challenging and computationally expensive task that usually depends on adequate training and deep domain knowledge.

In this work, an empathetic conversational agent encompassing two main challenges, namely emotion recognition and sentence synthesis is considered. In contrast to early developments of conversational systems that focus on hand-crafted rules, this implemented agent makes use of different variants of neural networks including a convolutional neural network with long short term memory for emotion recognition and a sequence-to-sequence model for response generation.

## Introduction

Conversation being an indispensable component of social interaction is one of the primary ways by which humans express emotions, feelings and traits. During the last few decades, conversational agents commonly known as chatbots have evolved as software applications that make use of natural languages to simulate human conversations from either voice commands or text or even both.

Nowadays, conversational agents are able to hold dialogues coherently with humans about a myriad of topics ranging from current affairs to personal assistance. These agents may come in varied forms including integrated softwares such as Cortana, Google Now, and Siri to standalone devices such as Amazon Alexa. The evolution of chatbots has proved to be promising with an increased investment from a huge number of companies.

Most commercial bots, however, cannot yet respond with attached emotions in order to demonstrate empathy towards their users. Although this concern might be tolerable for conversational agents designed for utilitarian purposes, it can be controversial when it comes to supporting mental health applications. According to the World Health Organization, approximately 280 million people suffer from depression worldwide. They further reported a blatant caveat between the need for the treatment of mental disorders and its provision across the globe. In addition, around 85 percent of people in middle-income countries receive no treatment for their disorders because of the existence of a social stigma around mental disorders and the lack of sufficient resources such as trained health-care providers.

As a result, this often leads to silent sufferings, incorrect diagnosis or misuse of antidepressants, thereby exhibiting an increasing need for the implementation of an empathetic agent that can provide adequate help and support to its users. Given that empathy-abled conversational bots are a fairly novel area of research, they often demonstrate limitations such as repetition of words, ambiguity, dialogue contradiction and shallow comprehension.

In this project, we aim to improve upon the current conversational bot by training them to understand the nuanced user emotions and incorporating dialogues in ways that approaches or matches human proficiency. Within this work, different variants of deep learning models are used including a convolutional neural network with long short term memory (CNN-LSTM) model to retrieve existing responses and a sequence-to-sequence (seq2seq) prediction model to generate new responses.

## Aims and Objectives

The aim of this project is to address the lack of empathy and specificity found in several existing chatbots by implementing a text-based bot that can understand user emotions and respond convincingly to express its empathetic support in ways that approaches or matches human capabilities. The key objectives to achieve this work are as follows:

1.  Research for an appropriate corpus that focuses on one-to-one emotional support conversations, preferably derived from a counselling domain with a verified speaker.
2.  Pre-process raw data using normalization and perform exploratory data analysis through visualization to enhance the training process, and hence performance of the learning algorithm.
3.  Investigate on the distinctive neural networks for Natural Language Processing (NLP) including MLP, CNN, RNN and LSTM and exploring their primary functionalities and benefits.
4.  Implement a CNN-LSTM model for retrieval-based responses and an encoder-decoder LSTM model for generation of new responses. Adopt a hybrid approach through intent classification thereby implementing the better qualities of the models.
5.  Evaluating the implemented language models by statistical metrics such as the BLEU score and METEOR score in order to define a measure of success. Further assessing the final model based on user tests and a preconceived usability questionnaire riveted towards fluency, empathy and relevancy.

## System Architecture

This projects differs from previous works such that it focuses on three main components including empathy, fluency and relevancy. In order to do so, I define empathy as the ability to understand and reciprocate another person’s feelings. Thus, the underlying system will require user query understanding along with emotion recognition and a feedback mechanism that allows the system to improve its performance based on user responses.

<figure>
<img src="/images/projects/empathetic-conversational-agent/system-arc2-2-e1658056817283.png" alt="Figure 2: System architecture showing implementation components" loading="lazy" decoding="async" width="795" height="245" />
<figcaption>Figure 2: System architecture showing implementation components</figcaption>
</figure>

## Design Principles

Ten key principles are followed prior to implementation such that they focus on prompt, design, discoverability and error handling. Each factor is chosen such that it relates to the domain and purpose of the agent. These are as shown below.

-   **Empathy:** The agent shall demonstrate the ability to understand the user’s feelings to provide emotional and mental health support.
-   **Maxim of manners:** The bot shall be able to communicate clearly and without ambiguity thereby making its purpose clear.
-   **Response time:** The bot shall be able to reply fast and efficiently when prompted by the user.
-   **Ease of use:** Interaction with the conversational agent shall be effortless.
-   **Personality:** The bot shall demonstrate authenticity by providing greetings and self introductions.
-   **Maxim of quantity:** The answer generated by the bot shall be of adequate amount, neither too short nor too cumbersome.
-   **Initiative:** The bot shall be able to intiate a conversation and offer cues for further dialogues.
-   **Breadth of knowledge:** The bot shall be knowledgeable when queried on topics outside of its immediate domain.
-   **Sensitivity to safety and social concerns:** The system shall be able to detect social concerns to respond safely and refer to a helpline if needed.
-   **Themed discussion:** The agent shall be able to maintain a conversational theme and keep track of the context.

## Methodology

Theoretically defined as subfield of linguistics and artificial intelligence, Natural Language Processing concerns analysing and understanding naturally occurring texts in order to produce human-like language content. Manipulation of large quantities of unstructured texts for semantic extraction such that it can be used in algorithmic development has been recognised as an essential area of research in NLP. This can be divided into three steps including text preprocessing and text representation.

### Text Preprocessing

Text preprocessing is a traditionally essential step aimed at cleaning textual data to remove noise.

-   **Cleanin**g: Special characters including punctuation symbols and brackets are removed.
-   **Tokenisation:** Separating a document into smaller units called tokens, most commonly represented as single words.
-   **Stemming:** Derived words are reduced into their morphemes. For instance the stem of the words ‘running’ and ‘runs’ would be ‘run’.
-   **Stopword removal:** Stopwords are available in abundance in human language and often carry little useful information. Some examples of stopwords include ‘can’, ‘will’, ‘me’. Removing these low-level information allows us to focus on more important words.

### Text Representation

Text representation is the process of numerically representing unstructured texts such that they can be fed into algorithms. Vector spaces gives us a notion of distance and similarity. Some common techniques of text representation include the Bag-of-Words model, tf-idf and distributional semantics.

The BoW model converts text into fixed-length vectors by counting the occurrences of a word in a document. This process requires a vocabulary of words in the document and a measure of the presence of known words. Given the following documents, a vocabulary of 6 unique words can be designed. Using the vocabulary, a fixed length representation can be created whereby each word is represented using the binary value 1 indicating the presence of the word and 0 indicating the opposite. The vectorised representation of each line would be as shown in the diagram below.

<figure>
<img src="/images/projects/empathetic-conversational-agent/bow.png" alt="Figure 3: Bag-of-Words Model" loading="lazy" decoding="async" width="562" height="398" />
<figcaption>Figure 3: Bag-of-Words Model</figcaption>
</figure>

Since the length of each vector is equal to the number of known words, the vector representation of the documents augments with an increase in vocabulary size. Given a significantly large corpus, this would result in a sparse representation whereby a vector might contain numerous zero scores. Sparse vectors use up more computational resources and are harder to model due to their time complexities.

A **reparative approach** to this problem would be to use the Term-Frequency Inverse Document Frequency (tf-idf) method, that evaluates the relevancy of a word in a document with respect to a collection of documents. Given the word w in a document d, the tf-idf score can be computed using the following formula,

<figure>
<img src="/images/projects/empathetic-conversational-agent/weight-formula.png" alt="Figure 4: Term frequency-inverse document frequency formula" loading="lazy" decoding="async" width="725" height="77" />
<figcaption>Figure 4: Term frequency-inverse document frequency formula</figcaption>
</figure>

where frequency(w, V)) is the number of instances the word w appears in the document d, N is the total number of documents in the collection, and n is the number of documents that contain the word w. While this approach is useful in representing words such that they are not affected by the size of the corpus, there stills remains a void in understanding the context of the word. For instance, detecting similarity between the word ’joyful’ and ’elated’ would require further processing on the documents.

As such, distributional semantics that include word embedding and GloVe embedding are considered. Word embedding is the process of encoding textual data into a vector whereby adjacent words in the vector space are expected to have similar meaning. A word embedding can be defined as a dense representation of words that preserve some properties of the words. Word2Vec is an efficient technique used for learning word associations in a significantly large corpus. It learns the word embedding by either using context to predict a target word or using a word to predict a target context. The Global Vectors for Word Representation or GloVe is a type of machine learning algorithm that learns patterns from unsupervised data, mainly aimed at producing vector representations of words. It is trained on clusters of word-to-word occurrences.

## Deep Learning in NLP

To find out more about the deep neural networks in natural language processing, check out my post from [here](https://umritsneha.wordpress.com/2022/07/17/deep-learning-in-nlp/).

## Design

The language of choice to implement the back-end of the proposed work is Python mainly due to the ease and availability of its packages, with the most essential one being Keras, used to run and evaluate the deep learning models. Keras is a high-level neural network API that runs on top of the TensorFlow library while offering consistent practices for reducing cognitive load. Some of the most commonly used libraries in this work include the Natural Language Toolkit (NLTK), which is used for preprocessing textual contents, Scikit-Learn (Sklearn), a machine learning library used for splitting the dataset into train and test sets, and Pandas dataframe for loading csv files. Other packages utilised, include Matplotlib, which is a comprehensive plotting library used to visualize data, Numpy for array vectorization and Scipy for similarity computation.

The Artificial Intelligence Markup Language (AIML) interpreter package is further used for to design fallback responses. The main project codes are written and run using PyCharm while the preliminary test codes were interpreted using Jupyter Notebbok. The front-end includes a web application which is implemented using CSS, HTML and Javascript. The python Flask module is used to render the script files and the web application is run on localhost. SQLite library is used for internal storage of the conversation history as well as retrieval of past dialogues using varied SQL queries.

## Dataset Chosen

The datasets used include the Facebook AI Empathetic Dialogue (ED) \[35\] and the Counsel Chat therapy data. In addition to the empathetic datasets, a small talk corpus is further created.

### Counsel Chat Therapy Data

Counsel Chat is an online platform consisting of a community of verified experts who tend their help to potential clients. The dataset obtained involves topical questions raised by the users and answered by a licensed counsellor. Although the data does not contain continuous one-to-one conversations between a therapist and a patient, it covers multiple topics of single talks. The data is contained within a CSV file with more than 2000 questions and answers presented within 10 columns namely the question index, question title, question link, topic, therapist details, response, upvotes and split. The crucial aspects of this dataset lie in the fact that the responses come from domain experts and these questions vary from topic to topic. A disadvantage of this dataset however, if that it contains a limited number of questions and answers to train a deep learning model.

### Facebook AI Empathetic Dialogue

The Empathetic Dialogues (ED) corpus consists of 24850 multi-turn conversations between a speaker and a listener constructed by Rashkin et al.(2019). Within the conversations, the listener tries to understand the underlying emotions expressed by the speaker and responds empathetically based on the feelings detected. The dataset is divided into three CSV files namely train, test and valid with each file having 8 columns. The latter includes a conversation index that distinctly identifies each prompt, a speaker identifier, an utterance index that counts the number of different answers for similar prompts, the topic being discussed, the prompt as queried by the speaker and the response generated by the listener. With more than 60 different emotions being expressed within the conversations, this corpus will allow us to implement an emotion classifier that can be used to detect the user’s sentiment during conversations.

### Small Talk Corpus

A small talk dataset is extracted from Kaggle and is modified to fit the responses to the desired context. The data is contained within a json file with a set of patterns and responses. This corpus is mainly used for generating greetings and courtesy responses.

## Data Visualisation

In order to obtain a clear and immediate insight into our chosen dataset, we perform data visualisation using Matplotlib. The distribution of responses per question is plotted for both datasets. Most queries from the Counsel Chat dataset have at least two responses. For the ED dataset, it can be observed how all of the questions have at least one response with the maximum number of responses per question being eight. The majority of questions within the ED corpus have four of five responses.

<figure>
<img src="/images/projects/empathetic-conversational-agent/distribution-of-resp.png" alt="Figure 9: Distribution of responses per question" loading="lazy" decoding="async" width="920" height="357" />
<figcaption>Figure 9: Distribution of responses per question</figcaption>
</figure>

Next, the number of questions asked by the user in each dataset is plotted against the conversational context. The number of distinct topics in each dataset is obtained by grouping the context column into a list and counting each topic using set() and len() functions. The counsel chat corpus consists of 31 distinct topics ranging from depression to family conflicts while the ED dataset is distributed across a range of 32 different emotions such as joyful or angry. In the Counsel Chat dataset, we can observe that depression is the most common topic of discussion with more than 120 questions related to it. The topics that were least discussed includes self-harm, adolescents and military issues.

<figure>
<img src="/images/projects/empathetic-conversational-agent/cc-topics.png" alt="Figure 10: Counsel chat distribution of topics" loading="lazy" decoding="async" width="1024" height="505" />
<figcaption>Figure 10: Counsel chat distribution of topics</figcaption>
</figure>

From the ED dataset, it can be discerned that the emotions detected from the conversations are almost equally spread. This indicates that the dataset is sufficiently spread across varied topics.

<figure>
<img src="/images/projects/empathetic-conversational-agent/ed-topics.png" alt="Figure 11: Empathetic dialogues distribution of topics" loading="lazy" decoding="async" width="1024" height="503" />
<figcaption>Figure 11: Empathetic dialogues distribution of topics</figcaption>
</figure>

In order to obtain a better insight on the responses that our chatbot will generate, the distribution of response length is plotted. It can be seen that the responses pertaining to the Counsel Chat dataset are too lengthy and might require further processing or summarization. The ED dataset required further cleaning due to incorrect placement of text within the utterance column. However, it was found that the most of the responses had a length of at most 110 words.

<figure>
<img src="/images/projects/empathetic-conversational-agent/answer-length.png" alt="Figure 12: Distribution of answer length" loading="lazy" decoding="async" width="1024" height="390" />
<figcaption>Figure 12: Distribution of answer length</figcaption>
</figure>

## Intent Classification

User intent represents a mapping between the user utterance and the action to be undertaken by the system. To generate responses that best satisfies the user’s query, the intent of the user utterance is classified as either small talk or counsel chat. This is used to determine if an existing response is to be retrieved from the small talk dataset or if a new response is to be generated using counsel chat dataset. A labelled dataframe containing dialogue utterances from the small talk and counsel chat dataset is created and loaded into a csv file.

<figure>
<img src="/images/projects/empathetic-conversational-agent/intent-class-data.png" alt="Figure 13: Small talk dataset example" loading="lazy" decoding="async" width="433" height="265" />
<figcaption>Figure 13: Small talk dataset example</figcaption>
</figure>

The user utterances are filtered and pre-processed into model understandable form. Given a binary classification problem with a considerably concise dataset, a standard LSTM model is implemented.

<figure>
<img src="/images/projects/empathetic-conversational-agent/plots-intent-class.png" alt="Figure 14: Accuracy and loss plots for intent classification" loading="lazy" decoding="async" width="1023" height="357" />
<figcaption>Figure 14: Accuracy and loss plots for intent classification</figcaption>
</figure>

From the plot of accuracy, we can see that both the training and validation set perform with high accuracy thus indicating that the model requires fewer epochs to learn. When evaluated on a separate test set, a high accuracy of 98.5 and loss of 5.1 is further obtained thereby indicating that the model performs considerably well on unseen data. While a substantially high performance is obtained on the train set, it cannot be induced that the model overfits as it seemingly performs well on the test data. A reason for the high accuracy could be the simplicity of the model and problem. The table below shows some of the results obtained when predicting user intents.

<figure>
<img src="/images/projects/empathetic-conversational-agent/table.png" alt="Figure 15: Results obtained from intent classification" loading="lazy" decoding="async" width="827" height="311" />
<figcaption>Figure 15: Results obtained from intent classification</figcaption>
</figure>

## Emotion Recognition

The emotion expressed within a user utterance is detected and used in generating personalised responses. The Facebook AI empathetic dialogue dataset is used to train the model. A hybrid CNN-LSTM model is used as it helps us to include the self-learning mining features of the standard CNN model along with LSTM’s ability to learn historical information. Solely using a CNN model demonstrates limitations in the accuracy obtained while using only a simple LSTM model over a significantly large amount of data proves to be computationally expensive. The CNN-LSTM model with several layers is used as it helps achieve a higher accuracy in a shorter time period. Both the input data and label are pre-processed before passing it into our model.

<figure>
<img src="/images/projects/empathetic-conversational-agent/plots-emo-class.png" alt="Figure 16: Accuracy and loss plots for emotion classification" loading="lazy" decoding="async" width="1024" height="366" />
<figcaption>Figure 16: Accuracy and loss plots for emotion classification</figcaption>
</figure>

Both the accuracy and loss are plotted for the training and validation dataset. The accuracies obtained on both the training and validation dataset are high. When run on the test set, the model performs considerably well with an accuracy of 93.8 percent thus implying that the emotion classification model is learning generalisable knowledge. Tabulated below are the results obtained when classifying the emotions recognised within different user utterances.

<figure>
<img src="/images/projects/empathetic-conversational-agent/emotion-detected.png" alt="Figure 17: Results obtained from emotion classification" loading="lazy" decoding="async" width="795" height="406" />
<figcaption>Figure 17: Results obtained from emotion classification</figcaption>
</figure>

## Response Retrieval

Each utterance-response pair within the small talk dataset is classified according to a tag with a total of 23 different categories. The tag is used for comparison and retrieval of a random response from the corpus. The small talk dataset is pre-processed. Given that it is a multi-class problem, a CNN-LSTM model is used for faster optimisation and better overall performance.

<figure>
<img src="/images/projects/empathetic-conversational-agent/plots-response-retrieval.png" alt="Figure 18: Accuracy and loss plots from tag classification" loading="lazy" decoding="async" width="1024" height="355" />
<figcaption>Figure 18: Accuracy and loss plots from tag classification</figcaption>
</figure>

The accuracy obtained on the validation set is approximately half the accuracy obtained on the training set. It can also be observed that the validation accuracy ceases to increase after 0.6 whilst the training accuracy increases beyond 0.8. A separate set of test data yields an accuracy of 54.8 percent. It can be deduced that the model is too closely aligned with the train data points and is only useful in reference to its initial data set. Tabulated below are some examples of responses that are retrieved.

<figure>
<img src="/images/projects/empathetic-conversational-agent/response-ret-ans.png" alt="Figure 19: Results from response retrieval" loading="lazy" decoding="async" width="643" height="258" />
<figcaption>Figure 19: Results from response retrieval</figcaption>
</figure>

## Context Management

In order to generate more personalised responses, the system retains the user’s first name and later implements it in different contexts, by concatenating the name with the retrieved responses. A database implementing three tables namely user table, chat history and feedback table is created.

Within the user table, the name and email as well as the number of times the user has been active is stored. The chat history saves the user utterance, bot response, user intent, emotion detected and tag. The feedback table is used to know whether the user found the conversation meaningful.

## Response Generation

Since the conversational agent cannot solely rely on retrieval-based responses to provide empathetic support, a response generation model is developed whereby the confidence score of each newly generated response is computed and compared against a threshold. An encoder-decoder model based on the LSTM architecture is proposed to generate new responses using the counsel chat dataset. Seq2Seq models have shown impressive results in neural machine-translation systems. LSTM networks are beneficial in the way that they overcome problems of vanishing and exploding gradients with a low computational complexity to update each weight, thereby, making it an ideal choice for this model.

The question and answer text are pre-processed to make them ideal for training. A vocabulary is created containing a set of unique words used in the text corpus. Each answer text is padded with start-of-sentence and end-of-sentence tokens. Two lists of vectorised tokens each representing questions and answers texts respectively are generated and padded to a maximum length of 20. A pre-trained glove embedding is loaded and used to create the embedding matrix. The model is divided into two sub-models, namely the encoder which is used to generate a fixed-length vector encoding of the input sequence and the decoder model which predicts each output sequence per time step.

<figure>
<img src="/images/projects/empathetic-conversational-agent/gen-plots.png" alt="Figure 20: Accuracy and loss plots from response generation model" loading="lazy" decoding="async" width="1022" height="373" />
<figcaption>Figure 20: Accuracy and loss plots from response generation model</figcaption>
</figure>

A high accuracy is obtained on the training set while a comparatively lower accuracy is obtained on the validation set. A similar deduction can be made from the loss plot thereby inferring that the model overfits. The accuracy on the validation set ceases to increase as the number of epochs reaches 60 thus indicating that it is unable to generalise unseen data.

<figure>
<img src="/images/projects/empathetic-conversational-agent/gen-table.png" alt="Figure 21: Results generated from sequence to sequence model" loading="lazy" decoding="async" width="903" height="298" />
<figcaption>Figure 21: Results generated from sequence to sequence model</figcaption>
</figure>

The table above shows some instances of new responses generated using the encoder-decoder model. Although most of the responses try to address the user query with empathy, it can be observed how a few of them tend to be ambiguous especially at the end of the sentence.

## Fallback Responses

A confidence score algorithm is added to cater for the less meaningful responses generated. This is done by using the set of questions and summarised answers from the counsel chat dataset. Using cosine similarity, the question with the highest similarity is fetched and the existing answer is compared with the newly-generated answer. The confidence score ranges from 0 to 1 with values closer to 1 indicating a higher confidence in the generated answer. If a score of less then 0.15 is obtained, a template is used to return a set response.This is achieved using AIML or Aritificial Intelligence Markup Language, which is an XML dialect for creating natural languages.

A set of patterns with corresponding templates are defined. The responses are such that they tend to mirror the user utterance by adding a segment of the user text in to the response. This technique helps to user to paraphrase their input while still keeping the conversation engaging. In the event that a confidence score of zero is obtained a random apology response is returned that conveys the emotion detected from the previous utterance and while urging the user to elaborate.

## User Interface

A simplistic user interface is designed such that it takes in the user name and email, proceeds to the chat box and ends with a quick feedback screen. In order to implement this, an HTML file is created whereby different container elements are defined. Within the HTML file, style sheets and scripting files are called.

<div class="gallery">
<img src="/images/projects/empathetic-conversational-agent/user-details-form-2.png" alt="User details form" loading="lazy" decoding="async" width="866" height="668" />
<img src="/images/projects/empathetic-conversational-agent/user-chat-screen-1.png" alt="User chat screen" loading="lazy" decoding="async" width="866" height="672" />
<img src="/images/projects/empathetic-conversational-agent/user-chat-screen-2.png" alt="User chat screen" loading="lazy" decoding="async" width="857" height="671" />
<img src="/images/projects/empathetic-conversational-agent/end-chat-button.png" alt="End chat button" loading="lazy" decoding="async" width="847" height="676" />
<img src="/images/projects/empathetic-conversational-agent/user-feedback-screen.png" alt="User feedback screen" loading="lazy" decoding="async" width="852" height="658" />
</div>

## Evaluation

## Statistical Metrics

The Bilingual Evaluation Understudy (BLEU) score is a metric that evaluates machine-translated text by comparing it to a set of high-quality reference. The BLEU score is a number ranging from 0 to 1 such that a value closer to one indicates a higher similarity between the system-generated text and the reference text \\cite{13}. In order to produce a reference dataset, the text summarisation algorithm is used to extract meaningful responses from the counsel chat dataset. The questions and responses from both the small talk and the counsel chat datasets are extracted.This referential dataset is used to calculate the evaluation metrics. The BLEU score can be mathematically defined as,

<figure>
<img src="/images/projects/empathetic-conversational-agent/bleu-score-formula.png" alt="Figure 22: BLEU score formula" loading="lazy" decoding="async" width="1024" height="83" />
<figcaption>Figure 22: BLEU score formula</figcaption>
</figure>

with the precision metric acting as an n-gram overlap that counts how many n-grams match their counterpart in the reference text. A sample chat history pertaining to a set of 20 questions and answers are extracted from the sqlite database. The BLEU score is computed for each question-answer pair using the reference data and an average score is computed thereby giving the following results.

To underpin the scores obtain and reinforce our results, the Metric for Evaluation of Translation with Explicit ORdering (METEOR) score is also computed. While the BLEU score is dependent on precision only, METEOR score applies recall with precision further emphasizing on recall thereby yielding more promising results. The same reference data and process is repeated for the computation of the METEOR score. The latter is known to produce better correlation with human judgement when compared to BLEU score as it uses explicit word-to-word matches between the generated text and the given reference transcript.

<figure>
<img src="/images/projects/empathetic-conversational-agent/eval-metric.png" alt="Figure 23: BLEU and Meteor scores" loading="lazy" decoding="async" width="385" height="88" />
<figcaption>Figure 23: BLEU and Meteor scores</figcaption>
</figure>

The table above shows the average score obtained for each evaluation metric. Both metrics demonstrates almost similar ranges, thereby affirming the results obtained from both experiments. While the scores obtained might not be significantly high enough to indicate a perfect match, a BLEU score between the range 0.3 to 0.4 can be interpreted as understandable to good response generation.

## User Testing

There has been notable debate regarding the aptness of these automatic evaluation metrics for synthesising new sentences. Liu et al. (2016) demonstrated in their paper that most of these evaluation metrics such as BLEU score correlate poorly with human judgements. Thus, in order to provide a fair assessment to the implemented system, user testing is further carried out. Human participants from both technical and non-technical domains belonging to an age range of above 18 are recruited anonymously. A minimum of 15 participants are enlisted. A controlled experiment is carried out whereby each user is given at least seven minutes to converse with the agent. The former is then asked to fill in a questionnaire that focuses on the ten each descriptively explained to the user along with follow-up questions.

Each factor is rated using a five-point likert-type scale. To evaluate the results obtained from the user tests, the feedback obtained on each principle is considered such that a key factor with a high consensus highlights the strengths of the system while a factor with a low consensus indicates that the bot would potentially require further improvement in that domain. 67 percent of the users were aged between 18 to 24 with the majority of the users not having a prior experience with empathetic conversational agents. It can be observed how empathy, personality, initiative and ease of use were the key factors to receive the highest consensus.

<figure>
<img src="/images/projects/empathetic-conversational-agent/user-satisfied.png" alt="Figure 24: Factors with highest user satisfaction" loading="lazy" decoding="async" width="742" height="285" />
<figcaption>Figure 24: Factors with highest user satisfaction</figcaption>
</figure>

The factors that obtained the lowest consensus includes breadth of knowledge, maxim of manners and themed discussion thus implying that the system can be improved in those domains.

<figure>
<img src="/images/projects/empathetic-conversational-agent/user-disatisfied.png" alt="Figure 25: Factors with highest user dissatisfaction" loading="lazy" decoding="async" width="697" height="276" />
<figcaption>Figure 25: Factors with highest user dissatisfaction</figcaption>
</figure>

## Summary and Reflections

Unlike early systems ostensibly designed for utilitarian purposes, this work is implemented as an emotional support agent endowed with empathetic skills integrating corpus based techniques with a speech synthesis model. Throughout this project, different variants of neural networks were compared and evaluated such that the model with the higher accuracy was chosen. Through statistical evaluation metrics, it can be further deduced that the model produces understandable and satisfactory responses. When tested on ten distinctive design principles, the conversational agent showcases high performance on factors such as empathy simulation, trait, initiation of conversation, and perceived ease of use.

Whilst the implemented system achieves the predefined set of design principles, there are several limitations as to how the system was developed and evaluated. For instance, the counsel chat dataset used for sentence synthesis proved to be inadequate when training a deep learning model. A better instance would have been to make use of multi-turn conversations held in a counselling domain. The bias present in the chosen dataset was not assessed thereby questioning the integrity of the system. Moreover, model training proved to be computationally expensive. Given the limited amount of computational power, the training epochs along with the data size had to be reduced. The agent was further tested with a restricted amount of users. Since the system mostly focuses on empathetic conversations, an improved version of user tests, would have been to conduct each experiment by providing the user a cue card describing a set scenario and personality based on which the agent can be tested. This would allow for further discoverability and distinctive emotional contexts could have been assessed.

The conversational agent can be improved upon by using pre-trained transformer models such as the GPT-3 model with further fine tuning through empathetic datasets preferably ran on GPU. Irrespective of the model complexity and computational power used, a conversational agent designated for mental health support, with even a simulacrum of empathy is entitled to ethical implications. As such, a controlled study that assesses the potential iatrogenic effects on the user’s well being over time should be carried out.

**Supervisor: Dr. Ke (Adam) Zhou**
