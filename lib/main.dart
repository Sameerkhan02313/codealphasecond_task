import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const QuoteApp());

class Quote {
  final String text;
  final String author;
  const Quote(this.text, this.author);
}

const List<Quote> quotes = [
  Quote('The only way to do great work is to love what you do.', 'Steve Jobs'),
  Quote('Imagination is more important than knowledge.', 'Albert Einstein'),
  Quote('The unexamined life is not worth living.', 'Socrates'),
  Quote('I think, therefore I am.', 'René Descartes'),
  Quote('Well done is better than well said.', 'Benjamin Franklin'),
  Quote('The journey of a thousand miles begins with a single step.', 'Lao Tzu'),
  Quote('Stay hungry, stay foolish.', 'Steve Jobs'),
  Quote('The best way to predict the future is to invent it.', 'Alan Kay'),
  Quote('Talk is cheap. Show me the code.', 'Linus Torvalds'),
  Quote('Premature optimization is the root of all evil.', 'Donald Knuth'),
  Quote('First, solve the problem. Then, write the code.', 'John Johnson'),
  Quote('Whether you think you can, or you think you can\'t, you\'re right.',
      'Henry Ford'),
];

class QuoteApp extends StatelessWidget {
  const QuoteApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Random Quotes',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
    home: const QuoteScreen(),
  );
}

class QuoteScreen extends StatefulWidget {
  const QuoteScreen({super.key});

  @override
  State<QuoteScreen> createState() => _QuoteScreenState();
}

class _QuoteScreenState extends State<QuoteScreen> {
  final Random _random = Random();
  late Quote _current;

  @override
  void initState() {
    super.initState();
    // A random quote is shown as soon as the app opens.
    _current = quotes[_random.nextInt(quotes.length)];
  }

  void _newQuote() {
    Quote next;
    // Keep picking until it is different from the current quote.
    do {
      next = quotes[_random.nextInt(quotes.length)];
    } while (identical(next, _current));
    setState(() => _current = next);
  }

  void _copyQuote() {
    Clipboard.setData(
        ClipboardData(text: '"${_current.text}" - ${_current.author}'));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Quote copied')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Random Quote'), centerTitle: true),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 400),
                      child: Column(
                        key: ValueKey(_current.text),
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.format_quote,
                              size: 56, color: scheme.primary),
                          const SizedBox(height: 16),
                          Text(
                            _current.text,
                            textAlign: TextAlign.center,
                            style: textTheme.headlineSmall
                                ?.copyWith(fontStyle: FontStyle.italic),
                          ),
                          const SizedBox(height: 24),
                          Text(
                            '- ${_current.author}',
                            style: textTheme.titleMedium?.copyWith(
                              color: scheme.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: _newQuote,
                      icon: const Icon(Icons.refresh),
                      label: const Text('New Quote'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  IconButton.filledTonal(
                    tooltip: 'Copy',
                    onPressed: _copyQuote,
                    icon: const Icon(Icons.copy),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}