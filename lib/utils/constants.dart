import 'dart:math';

class Constants {
  static const List<String> motivationalQuotes = [
    "The only bad workout is the one that didn't happen.",
    "Believe you can and you're halfway there.",
    "Your body can stand almost anything. It's your mind that you have to convince.",
    "The only person you are destined to become is the person you decide to be.",
    "Strength does not come from physical capacity. It comes from an indomitable will.",
    "Today's actions are tomorrow's results.",
    "Success is not final, failure is not fatal: It is the courage to continue that counts.",
    "The mind is the limit. As long as the mind can envision the fact that you can do something, you can do it.",
    "Train hard, live clean, be proud.",
    "Discipline is choosing between what you want now and what you want most.",
    "It's not about being the best. It's about being better than you were yesterday.",
    "Push yourself because no one else is going to do it for you.",
    "The pain you feel today will be the strength you feel tomorrow.",
    "Eat clean, train dirty, live happy.",
    "Motivation is what gets you started. Habit is what keeps you going.",
    "Don't wish for it, work for it.",
    "No pain, no gain. (Actually, know your limits!)",
    "Sweat is just your fat crying.",
    "You don't have to be extreme, just consistent.",
    "Small changes, big results."
  ];

  static String getRandomQuote() {
    final _random = Random();
    return motivationalQuotes[_random.nextInt(motivationalQuotes.length)];
  }
}