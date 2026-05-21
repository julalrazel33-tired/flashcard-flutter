import 'package:flutter/material.dart';
import 'package:rflutter_alert/rflutter_alert.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flashcard Quiz',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const FlashcardGame(),
    );
  }
}

class FlashcardGame extends StatefulWidget {
  const FlashcardGame({super.key});

  @override
  State<FlashcardGame> createState() => _FlashcardGameState();
}

class _FlashcardGameState extends State<FlashcardGame> {
  // Flashcard data - countries and their capitals
  final List<Map<String, String>> flashcards = [
    {'country': 'Afghanistan', 'capital': 'Kabul'},
    {'country': 'Albania', 'capital': 'Tirana'},
    {'country': 'Algeria', 'capital': 'Algiers'},
    {'country': 'Andorra', 'capital': 'Andorra la Vella'},
    {'country': 'Angola', 'capital': 'Luanda'},
    {'country': 'Argentina', 'capital': 'Buenos Aires'},
    {'country': 'Armenia', 'capital': 'Yerevan'},
    {'country': 'Australia', 'capital': 'Canberra'},
    {'country': 'Austria', 'capital': 'Vienna'},
    {'country': 'Azerbaijan', 'capital': 'Baku'},
    {'country': 'Bahamas', 'capital': 'Nassau'},
    {'country': 'Bahrain', 'capital': 'Manama'},
    {'country': 'Bangladesh', 'capital': 'Dhaka'},
    {'country': 'Barbados', 'capital': 'Bridgetown'},
    {'country': 'Belarus', 'capital': 'Minsk'},
    {'country': 'Belgium', 'capital': 'Brussels'},
    {'country': 'Belize', 'capital': 'Belmopan'},
    {'country': 'Benin', 'capital': 'Porto-Novo'},
    {'country': 'Bhutan', 'capital': 'Thimphu'},
    {'country': 'Bolivia', 'capital': 'La Paz'},
  ];

  late int currentIndex;
  late int score;
  late int totalAttempted;
  bool showAnswer = false;

  @override
  void initState() {
    super.initState();
    resetGame();
  }

  void resetGame() {
    setState(() {
      currentIndex = 0;
      score = 0;
      totalAttempted = 0;
      showAnswer = false;
    });
  }

  void markCorrect() {
    setState(() {
      score++;
      totalAttempted++;
    });
    nextQuestion();
  }

  void markWrong() {
    setState(() {
      totalAttempted++;
    });
    nextQuestion();
  }

  void nextQuestion() {
    setState(() {
      showAnswer = false;
      currentIndex++;
    });

    // Check if quiz is complete
    if (currentIndex >= flashcards.length) {
      showEndQuizAlert();
    }
  }

  void showEndQuizAlert() {
    Alert(
      context: context,
      type: AlertType.success,
      title: "Quiz Complete!",
      desc: "Final Score: $score / $totalAttempted",
      buttons: [
        DialogButton(
          onPressed: () {
            Navigator.pop(context);
            resetGame();
          },
          width: 120,
          child: const Text(
            "Play Again",
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
        )
      ],
    ).show();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Guess the Capital City'),
        backgroundColor: Colors.blue,
        elevation: 0,
      ),
      body: currentIndex >= flashcards.length
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.check_circle, size: 80, color: Colors.green),
                  const SizedBox(height: 20),
                  Text(
                    'Quiz Complete!',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Final Score: $score / $totalAttempted',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: resetGame,
                    child: const Text('Play Again'),
                  ),
                ],
              ),
            )
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    // Score display
                    Card(
                      color: Colors.blue,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          'Score: $score / $totalAttempted',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),

                    // Flashcard
                    Card(
                      elevation: 5,
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          children: [
                            Text(
                              'Country:',
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              flashcards[currentIndex]['country']!,
                              style: Theme.of(context).textTheme.headlineMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 40),
                            if (showAnswer) ...[
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.green[100],
                                  border: Border.all(color: Colors.green),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  children: [
                                    const Text(
                                      'Capital:',
                                      style: TextStyle(fontSize: 14),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      flashcards[currentIndex]['capital']!,
                                      style: Theme.of(context)
                                          .textTheme
                                          .headlineSmall
                                          ?.copyWith(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.green[700],
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ] else
                              const SizedBox(height: 60),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),

                    // Show Answer / Show Question buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              showAnswer = true;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.lightBlue,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 12),
                          ),
                          child: const Text(
                            'Show Answer',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              showAnswer = false;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.lightBlue,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 12),
                          ),
                          child: const Text(
                            'Show Question',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),

                    // Correct / Wrong buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton(
                          onPressed: markCorrect,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 30, vertical: 12),
                          ),
                          child: const Text(
                            'Correct',
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                        ),
                        ElevatedButton(
                          onPressed: markWrong,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 30, vertical: 12),
                          ),
                          child: const Text(
                            'Wrong',
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Reset button
                    ElevatedButton(
                      onPressed: resetGame,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 40, vertical: 12),
                      ),
                      child: const Text(
                        'Reset',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
