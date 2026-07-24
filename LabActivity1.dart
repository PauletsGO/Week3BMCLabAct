import 'dart:io';

void main() {
    bool running = true;

    while (running) {
        print('\n== Main Menu ==');
        print('1. Budget Tracker');
        print('2. Grade Calculator');
        print('3. Exit');

        stdout.write('\nChoose an options: ');
        String? choice = stdin.readLineSync();

        switch (choice) {
          case '1':
            budgetTracker();
            break;
          case '2':
            gradeCalculator();
            break;
          case '3':
            running = false;
            print('Thank you!');
            break;
          default:
            print('Invalid option, Try Again Later');
        }
    }
}

void budgetTracker() {
  print('\n== Budget Tracker ==');

  stdout.write('Monthly Allowance: ');
  double? allowance = double.tryParse(stdin.readLineSync() ?? '');
  if (allowance == null || allowance <= 0) {
    print('Invalid allowance.');
    return;
  }
    print('\n== Expenses Categories ==');
    print('Food');
    print('Transportation');
    print('School materials');
    print('Others\n');

  stdout.write('Food: ');
  double? food = double.tryParse(stdin.readLineSync() ?? '');
  if(food == null || food < 0) {
    food = 0;
  }
  stdout.write('Transportation: ');
  double? transport = double.tryParse(stdin.readLineSync() ?? '');
  if(transport == null || transport < 0) {
    transport = 0;
  }
  stdout.write('School Materials: ');
  double? school = double.tryParse(stdin.readLineSync() ?? '');
  if(school == null || school < 0) {
    school = 0;
  }
  stdout.write('Other: ');
  double? others = double.tryParse(stdin.readLineSync() ?? '');
  if(others == null || others < 0) {
    others = 0;
  }

  double totalExpenses = food + transport + school + others;
  double remaining = (allowance - totalExpenses);

  print('== Budget Summary ==');
  print('Allowance: $allowance');
  print('Total Expenses: $totalExpenses');
  print('Remaining: $remaining');
  print('Expense Percentage');
  print('Food: ${(food / allowance) * 100}%');
  print('Transportation: ${(transport / allowance) * 100}%');
  print('School Materials: ${(school / allowance) * 100}%');
  print('Other: ${(others / allowance) * 100}%');

  if (totalExpenses > allowance) {
    print('\nWarning: Your plan exceeds your allowance!');
  } else if (totalExpenses == allowance) {
    print('\nYou are spending exactly your allowance. No savings left.');
  } else if (remaining >= allowance * 0.20) {
    print('\nGreat! You are saving at least 20% of your allowance.');
  } else {
    print('\nYou are within budget, but your savings are less than 20%.');
  }
}

void gradeCalculator() {
  stdout.write('\n== Grade Calculator ==');
  stdout.write('\nNumbers of quizzes: ');
  int? NumQuiz = int.tryParse(stdin.readLineSync() ?? '');

  if (NumQuiz == null || NumQuiz <= 0) {
    print('Invalid count');
    return;
  }

  List<int> quiz = [];
  for (int i = 0; i < NumQuiz; i++) {
    stdout.write('Score for Quiz ${i + 1}: ');
    int? num = int.tryParse(stdin.readLineSync() ?? '');
    if(num == null) {
      print('Invalid Number using 0');
      num = 0;
    }
    quiz.add(num);
  }
  int sum = 0;
  for (int num in quiz) {
    sum += num;
  }

  double quizAverage = sum / quiz.length;
  print('Quiz Average: ${quizAverage.toStringAsFixed(2)}\n');

  stdout.write('Enter your midterm score: ');
    int? midtermScore = int.tryParse(stdin.readLineSync() ?? '');
  stdout.write('Enter your final score: ');
    int? finalScore = int.tryParse(stdin.readLineSync() ?? '');
  if(midtermScore == null || finalScore == null) {
      print('Invalid Number using 0');
      midtermScore = 0 - 100;
      finalScore = 0 - 100;
    }

  double finalGrade = quizAverage * 0.30 + midtermScore * 0.30 + finalScore * 0.40;
  print('== Final Grade Calculation ==');
  print('Final Grade: ${finalGrade.toStringAsFixed(2)}\n');
  if (finalGrade >= 90) {
    print('Excellent, Aliah! Grade: A');
  } else if (finalGrade >= 80) {
    print('Very good, Aliah! Grade: B');
  } else if (finalGrade >= 70) {
    print('Good, Aliah! Grade: C');
  } else if (finalGrade >= 60) {
    print('Needs improvement. Grade: D');
  } else {
    print('At risk, Aliah. Grade: F');
  }
}