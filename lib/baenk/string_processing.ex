defmodule Baenk.StringProcessing do
  @moduledoc """
  String processing benchmark functions.
  These functions use inefficient string algorithms to create CPU-intensive workloads.
  """

  @doc """
  Calculate Levenshtein distance between two strings using dynamic programming.
  O(m×n) complexity with simple DP table construction.
  """
  def levenshtein_distance(str1, str2) do
    list1 = String.graphemes(str1)
    list2 = String.graphemes(str2)
    len1 = length(list1)
    len2 = length(list2)

    # Initialize DP table
    dp = initialize_dp_table(len1 + 1, len2 + 1)

    # Fill first row and column
    dp = fill_base_cases(dp, len1, len2)

    # Fill the DP table
    calculate_levenshtein(dp, list1, list2, len1, len2)
  end

  defp initialize_dp_table(rows, cols) do
    for _i <- 0..(rows - 1) do
      for _j <- 0..(cols - 1), do: 0
    end
  end

  defp fill_base_cases(dp, len1, len2) do
    # Fill first row
    dp =
      for i <- 0..len1, reduce: dp do
        acc -> put_in(acc, [Access.at(i), Access.at(0)], i)
      end

    # Fill first column
    for j <- 0..len2, reduce: dp do
      acc -> put_in(acc, [Access.at(0), Access.at(j)], j)
    end
  end

  defp calculate_levenshtein(dp, list1, list2, len1, len2) do
    final_dp =
      for i <- 1..len1, reduce: dp do
        acc_i ->
          for j <- 1..len2, reduce: acc_i do
            acc_j ->
              char1 = Enum.at(list1, i - 1)
              char2 = Enum.at(list2, j - 1)

              cost = if char1 == char2, do: 0, else: 1

              deletion = get_in(acc_j, [Access.at(i - 1), Access.at(j)]) + 1
              insertion = get_in(acc_j, [Access.at(i), Access.at(j - 1)]) + 1
              substitution = get_in(acc_j, [Access.at(i - 1), Access.at(j - 1)]) + cost

              min_cost = min(deletion, min(insertion, substitution))
              put_in(acc_j, [Access.at(i), Access.at(j)], min_cost)
          end
      end

    get_in(final_dp, [Access.at(len1), Access.at(len2)])
  end

  @doc """
  Brute force string matching - search for pattern by checking every position.
  O(n×m) worst case, much simpler than efficient algorithms like KMP.
  """
  def brute_force_search(text, pattern) do
    text_len = String.length(text)
    pattern_len = String.length(pattern)

    if pattern_len > text_len do
      []
    else
      find_all_matches(text, pattern, 0, text_len - pattern_len + 1, [])
    end
  end

  defp find_all_matches(_text, _pattern, pos, max_pos, matches) when pos >= max_pos do
    Enum.reverse(matches)
  end

  defp find_all_matches(text, pattern, pos, max_pos, matches) do
    substring = String.slice(text, pos, String.length(pattern))

    new_matches =
      if substring == pattern do
        [pos | matches]
      else
        matches
      end

    find_all_matches(text, pattern, pos + 1, max_pos, new_matches)
  end

  @doc """
  Brute force string matching with character-by-character comparison.
  Even more inefficient as it doesn't use built-in string comparison.
  """
  def brute_force_char_by_char(text, pattern) do
    text_chars = String.graphemes(text)
    pattern_chars = String.graphemes(pattern)
    text_len = length(text_chars)
    pattern_len = length(pattern_chars)

    if pattern_len > text_len do
      []
    else
      find_matches_char_by_char(text_chars, pattern_chars, 0, text_len - pattern_len + 1, [])
    end
  end

  defp find_matches_char_by_char(_text_chars, _pattern_chars, pos, max_pos, matches)
       when pos >= max_pos do
    Enum.reverse(matches)
  end

  defp find_matches_char_by_char(text_chars, pattern_chars, pos, max_pos, matches) do
    match_found = check_pattern_at_position(text_chars, pattern_chars, pos, 0)

    new_matches =
      if match_found do
        [pos | matches]
      else
        matches
      end

    find_matches_char_by_char(text_chars, pattern_chars, pos + 1, max_pos, new_matches)
  end

  defp check_pattern_at_position(_text_chars, pattern_chars, _text_pos, pattern_pos)
       when pattern_pos >= length(pattern_chars) do
    true
  end

  defp check_pattern_at_position(text_chars, pattern_chars, text_pos, pattern_pos) do
    if text_pos + pattern_pos >= length(text_chars) do
      false
    else
      text_char = Enum.at(text_chars, text_pos + pattern_pos)
      pattern_char = Enum.at(pattern_chars, pattern_pos)

      if text_char == pattern_char do
        check_pattern_at_position(text_chars, pattern_chars, text_pos, pattern_pos + 1)
      else
        false
      end
    end
  end

  @doc """
  Find longest common subsequence between two strings using dynamic programming.
  O(m×n) complexity, CPU-intensive for long strings.
  """
  def longest_common_subsequence(str1, str2) do
    list1 = String.graphemes(str1)
    list2 = String.graphemes(str2)
    len1 = length(list1)
    len2 = length(list2)

    # Initialize DP table
    dp =
      for _i <- 0..len1 do
        for _j <- 0..len2, do: 0
      end

    # Fill DP table
    final_dp =
      for i <- 1..len1, reduce: dp do
        acc_i ->
          for j <- 1..len2, reduce: acc_i do
            acc_j ->
              if Enum.at(list1, i - 1) == Enum.at(list2, j - 1) do
                diagonal = get_in(acc_j, [Access.at(i - 1), Access.at(j - 1)])
                put_in(acc_j, [Access.at(i), Access.at(j)], diagonal + 1)
              else
                left = get_in(acc_j, [Access.at(i), Access.at(j - 1)])
                top = get_in(acc_j, [Access.at(i - 1), Access.at(j)])
                put_in(acc_j, [Access.at(i), Access.at(j)], max(left, top))
              end
          end
      end

    get_in(final_dp, [Access.at(len1), Access.at(len2)])
  end

  @doc """
  Count character frequency using nested loops (inefficient approach).
  O(n×k) where k is the number of unique characters.
  """
  def char_frequency_naive(str) do
    chars = String.graphemes(str)
    unique_chars = Enum.uniq(chars)

    Enum.map(unique_chars, fn char ->
      count =
        Enum.reduce(chars, 0, fn c, acc ->
          if c == char, do: acc + 1, else: acc
        end)

      {char, count}
    end)
  end

  @doc """
  Check if string is a palindrome using recursive approach.
  More CPU-intensive than simple string reversal check.
  """
  def is_palindrome?(str) do
    chars = String.graphemes(str)
    check_palindrome_recursive(chars, 0, length(chars) - 1)
  end

  defp check_palindrome_recursive(_chars, left, right) when left >= right, do: true

  defp check_palindrome_recursive(chars, left, right) do
    if Enum.at(chars, left) == Enum.at(chars, right) do
      check_palindrome_recursive(chars, left + 1, right - 1)
    else
      false
    end
  end

  @doc """
  Generate all possible substrings of a string.
  O(n³) complexity due to string slicing operations.
  """
  def all_substrings(str) do
    len = String.length(str)

    for i <- 0..(len - 1),
        j <- i..(len - 1) do
      String.slice(str, i, j - i + 1)
    end
  end

  @doc """
  String reversal using recursive character-by-character approach.
  More CPU-intensive than built-in string reversal.
  """
  def reverse_string_recursive(str) do
    chars = String.graphemes(str)

    reverse_chars_recursive(chars, [])
    |> Enum.join()
  end

  defp reverse_chars_recursive([], acc), do: acc

  defp reverse_chars_recursive([head | tail], acc) do
    reverse_chars_recursive(tail, [head | acc])
  end

  @doc """
  Find all anagrams of a target string within a list of words.
  Uses character frequency comparison for each word.
  """
  def find_anagrams(target, word_list) do
    target_freq = char_frequency_naive(target)

    Enum.filter(word_list, fn word ->
      word_freq = char_frequency_naive(word)
      frequencies_equal?(target_freq, word_freq)
    end)
  end

  defp frequencies_equal?(freq1, freq2) do
    sorted1 = Enum.sort(freq1)
    sorted2 = Enum.sort(freq2)
    sorted1 == sorted2
  end

  @doc """
  Generate a large random string for benchmarking.
  """
  def generate_random_string(length) do
    chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    char_list = String.graphemes(chars)
    char_count = length(char_list)

    1..length
    |> Enum.map(fn _ -> Enum.at(char_list, :rand.uniform(char_count) - 1) end)
    |> Enum.join()
  end

  @doc """
  Generate a string with repeated patterns for testing pattern matching.
  """
  def generate_pattern_string(pattern, repetitions) do
    String.duplicate(pattern, repetitions)
  end
end
