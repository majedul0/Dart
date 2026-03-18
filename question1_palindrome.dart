bool isPalindrome(String text) {
  String cleaned = text
      .replaceAll(RegExp(r'[^a-zA-Z0-9]'), '')
      .toLowerCase();
  
  return cleaned == cleaned.split('').reversed.join('');
}

String findLongestPalindrome(String text) {
  if (text.isEmpty) return '';
  
  String cleaned = text.toLowerCase();
  String longestPalindrome = '';
  
  for (int i = 0; i < cleaned.length; i++) {
    for (int j = i + 1; j <= cleaned.length; j++) {
      String substring = cleaned.substring(i, j);
      String cleanedSubstring = substring
          .replaceAll(RegExp(r'[^a-zA-Z0-9]'), '')
          .toLowerCase();
      
      if (cleanedSubstring.isNotEmpty &&
          cleanedSubstring == cleanedSubstring.split('').reversed.join('') &&
          cleanedSubstring.length > longestPalindrome.length) {
        longestPalindrome = cleanedSubstring;
      }
    }
  }
  
  return longestPalindrome;
}

void main() {
  print('=' * 50);
  print('Question 1: The Palindrome Detective');
  print('=' * 50);
  
  String test1 = "A man a plan a canal Panama";
  print('\nTest Case 1: "$test1"');
  print('Is Palindrome: ${isPalindrome(test1)}');
  print('Longest Palindrome: "${findLongestPalindrome(test1)}"');
  
  String test2 = "race a car";
  print('\nTest Case 2: "$test2"');
  print('Is Palindrome: ${isPalindrome(test2)}');
  print('Longest Palindrome: "${findLongestPalindrome(test2)}"');
  
  String test3 = "Hello World";
  print('\nTest Case 3: "$test3"');
  print('Is Palindrome: ${isPalindrome(test3)}');
  print('Longest Palindrome: "${findLongestPalindrome(test3)}"');
  
  print('\n--- Additional Test Cases ---');
  
  String test4 = "racecar";
  print('\nTest Case 4: "$test4"');
  print('Is Palindrome: ${isPalindrome(test4)}');
  print('Longest Palindrome: "${findLongestPalindrome(test4)}"');
  
  String test5 = "12321";
  print('\nTest Case 5: "$test5"');
  print('Is Palindrome: ${isPalindrome(test5)}');
  print('Longest Palindrome: "${findLongestPalindrome(test5)}"');
  
  String test6 = "Was it a car or a cat I saw?";
  print('\nTest Case 6: "$test6"');
  print('Is Palindrome: ${isPalindrome(test6)}');
  print('Longest Palindrome: "${findLongestPalindrome(test6)}"');
}
