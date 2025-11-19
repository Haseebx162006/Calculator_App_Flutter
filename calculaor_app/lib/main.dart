import 'package:calculaor_app/Provider/providers.dart';
import 'package:calculaor_app/Widgets/GradientSmallButton.dart';
import 'package:calculaor_app/Widgets/clearbutton.dart';
import 'package:flutter/material.dart';
import 'package:calculaor_app/Widgets/Button.dart';
import 'package:calculaor_app/Widgets/EllipseButton.dart';
import 'package:calculaor_app/Widgets/Themechanger.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:math_expressions/math_expressions.dart';

void main() {
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  final ValueNotifier<bool> isDarkMode = ValueNotifier(false);
  String answer = "";

  @override
  void dispose() {
    isDarkMode.dispose();
    super.dispose();
  }

  // ================================
  //  FIXED getexp() → No double signs
  // ================================
  void getexp(WidgetRef ref, String s) {
    final exp = ref.read(expression);

    const operators = ['+', '-', '×', '÷'];

    // Block starting with × or ÷
    if (exp.isEmpty && (s == '×' || s == '÷')) {
      return;
    }

    // Block double operators (like ++, --, ××, ÷÷)
    if (exp.isNotEmpty &&
        operators.contains(exp[exp.length - 1]) &&
        operators.contains(s)) {
      return;
    }

    ref.read(expression.notifier).state += s;
  }

  String result(String s) {
    try {
      s = s.replaceAll('×', '*');
      s = s.replaceAll('÷', '/');
      s = s.replaceAll('%', '/100');

      Parser p = Parser();
      Expression exp = p.parse(s);

      ContextModel cm = ContextModel();
      double eval = exp.evaluate(EvaluationType.REAL, cm);

      return eval.toString();
    } catch (e) {
      return "Error";
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: isDarkMode,
      builder: (context, isDark, _) {
        final Color backgroundColor =
        isDark ? const Color(0xff1E1E1E) : Colors.white;
        final Color panelColor =
        isDark ? const Color(0xff27292E) : const Color(0xffF5F5F5);
        final Color textColor = isDark ? Colors.white : Colors.black;

        return Consumer(
          builder: (context, ref, child) {
            final changed_exp = ref.watch(expression);

            return MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: ThemeData(
                brightness: isDark ? Brightness.dark : Brightness.light,
                scaffoldBackgroundColor: backgroundColor,
              ),
              home: Builder(
                builder: (context) {
                  final double displayHeight =
                      MediaQuery.of(context).size.height / 2.5;

                  return Scaffold(
                    backgroundColor: backgroundColor,
                    body: Stack(
                      children: [
                        // Display
                        Positioned(
                          top: 0,
                          left: 0,
                          right: 0,
                          height: displayHeight,
                          child: Container(
                            color: isDark ? Color(0xff1E1F23) : Colors.white,
                            alignment: Alignment.bottomRight,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 28, vertical: 20),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  reverse: true,
                                  child: Text(
                                    changed_exp.isEmpty ? "0" : changed_exp,
                                    style: TextStyle(
                                      fontSize: 32,
                                      fontWeight: FontWeight.w400,
                                      color: isDark
                                          ? Colors.grey[400]
                                          : Colors.grey[700],
                                      letterSpacing: 1.2,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  reverse: true,
                                  child: Text(
                                    answer.isEmpty ? "" : "= $answer",
                                    style: TextStyle(
                                      fontSize: 48,
                                      fontWeight: FontWeight.bold,
                                      color: textColor,
                                      letterSpacing: 1.5,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 20),
                              ],
                            ),
                          ),
                        ),

                        // Buttons Panel
                        Positioned(
                          top: displayHeight,
                          left: 0,
                          right: 0,
                          bottom: 0,
                          child: Container(
                            padding: const EdgeInsets.all(25),
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: panelColor,
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(30),
                                topRight: Radius.circular(30),
                              ),
                            ),
                            child: SingleChildScrollView(
                              child: Column(
                                children: [
                                  const SizedBox(height: 35),
                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [
                                      ThemeToggleButton(isDarkMode: isDarkMode),
                                      Button(
                                        title: "×",
                                        onPressed: () => getexp(ref, "×"),
                                      ),
                                      Button(
                                        title: "÷",
                                        onPressed: () => getexp(ref, "÷"),
                                      ),
                                      ClearButton(onClear: () {
                                        final currentExpression =
                                        ref.read(expression);
                                        if (currentExpression.isNotEmpty) {
                                          ref.read(expression.notifier).state =
                                              currentExpression.substring(
                                                  0, currentExpression.length - 1);
                                        }
                                        setState(() => answer = "");
                                      }),
                                    ],
                                  ),
                                  const SizedBox(height: 20),

                                  // Row 7 8 9 -
                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [
                                      Button(title: "7", onPressed: () => getexp(ref, "7")),
                                      Button(title: "8", onPressed: () => getexp(ref, "8")),
                                      Button(title: "9", onPressed: () => getexp(ref, "9")),
                                      Button(title: "-", onPressed: () => getexp(ref, "-")),
                                    ],
                                  ),
                                  const SizedBox(height: 20),

                                  // Row 4 5 6 +
                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [
                                      Button(title: "4", onPressed: () => getexp(ref, "4")),
                                      Button(title: "5", onPressed: () => getexp(ref, "5")),
                                      Button(title: "6", onPressed: () => getexp(ref, "6")),
                                      Button(title: "+", onPressed: () => getexp(ref, "+")),
                                    ],
                                  ),
                                  const SizedBox(height: 20),

                                  // Remaining rows
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                              children: [
                                                Button(
                                                    title: "1",
                                                    onPressed: () => getexp(ref, "1")),
                                                Button(
                                                    title: "2",
                                                    onPressed: () => getexp(ref, "2")),
                                                Button(
                                                    title: "3",
                                                    onPressed: () => getexp(ref, "3")),
                                              ],
                                            ),
                                            const SizedBox(height: 15),
                                            Row(
                                              mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                              children: [
                                                ButtonGradient(
                                                  onPressed: () {
                                                    ref
                                                        .read(expression.notifier)
                                                        .state = "";
                                                    setState(() => answer = "");
                                                  },
                                                ),
                                                Button(
                                                    title: "0",
                                                    onPressed: () => getexp(ref, "0")),
                                                Button(
                                                    title: ".",
                                                    onPressed: () => getexp(ref, ".")),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 30),
                                      GradientEqualsButton(
                                        onPressed: () {
                                          setState(() {
                                            answer = result(changed_exp);
                                          });
                                        },
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}
