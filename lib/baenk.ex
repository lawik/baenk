defmodule Baenk do
  @moduledoc """
  Baenk - A collection of CPU-intensive benchmark functions for Benchee.

  This module provides various algorithms that are intentionally inefficient
  to create predictable CPU-intensive workloads for benchmarking purposes.
  """

  alias Baenk.Mathematical
  alias Baenk.Sorting
  alias Baenk.Graphics
  alias Baenk.StringProcessing
  alias Baenk.Crypto

  def run_core_scenario() do
    parallel = 1000

    Benchee.run(
      %{
        "single core" =>
          {fn _ -> fixed_workload() end,
           before_scenario: fn _ ->
             single_core()
             :ok
           end},
        "multi core" =>
          {fn _ -> fixed_workload() end,
           before_scenario: fn _ ->
             multi_core()
             :ok
           end}
      },
      parallel: parallel
    )
  end

  @doc """
  Run a comprehensive benchmark suite with Benchee.
  """
  def run_benchmark_suite do
    # Prepare test data
    small_matrix = Mathematical.generate_matrix(10)
    large_list = Sorting.generate_large_list(1000)
    test_string = StringProcessing.generate_random_string(100)
    crypto_data = Crypto.generate_random_data(100)

    Benchee.run(%{
      # Mathematical benchmarks
      "fibonacci(25)" => fn -> Mathematical.fibonacci(25) end,
      "matrix_multiply(10x10)" => fn ->
        Mathematical.matrix_multiply(small_matrix, small_matrix)
      end,
      "prime_factorization(12345)" => fn -> Mathematical.prime_factorization(12345) end,
      "permutations([1,2,3,4,5])" => fn -> Mathematical.permutations([1, 2, 3, 4, 5]) end,
      "gcd_naive(1234, 5678)" => fn -> Mathematical.gcd_naive(1234, 5678) end,
      "power_naive(2, 20)" => fn -> Mathematical.power_naive(2, 20) end,

      # Sorting benchmarks
      "bubble_sort(100 items)" => fn -> Sorting.bubble_sort(Enum.take(large_list, 100)) end,
      "selection_sort(100 items)" => fn -> Sorting.selection_sort(Enum.take(large_list, 100)) end,
      "linear_search(1000 items)" => fn -> Sorting.linear_search(large_list, 500) end,
      "find_duplicates_naive(100 items)" => fn ->
        Sorting.find_duplicates_naive(Enum.take(large_list, 100))
      end,

      # Graphics benchmarks
      "mandelbrot_grid(20x20)" => fn ->
        Graphics.mandelbrot_grid(20, 20, -2.0, 1.0, -1.5, 1.5, 50)
      end,
      "monte_carlo_pi(10000)" => fn -> Graphics.monte_carlo_pi(10000) end,
      "game_of_life(10 gens)" => fn ->
        grid = Graphics.generate_random_grid(15, 15)
        Graphics.game_of_life_generations(grid, 10)
      end,

      # String processing benchmarks
      "levenshtein_distance" => fn ->
        StringProcessing.levenshtein_distance(test_string, String.reverse(test_string))
      end,
      "brute_force_search" => fn ->
        StringProcessing.brute_force_search(test_string, String.slice(test_string, 10, 5))
      end,
      "char_frequency_naive" => fn -> StringProcessing.char_frequency_naive(test_string) end,
      "all_substrings" => fn ->
        StringProcessing.all_substrings(String.slice(test_string, 0, 20))
      end,

      # Crypto benchmarks
      "caesar_cipher_all_shifts" => fn ->
        Crypto.caesar_cipher_all_shifts(String.slice(test_string, 0, 50))
      end,
      "simple_hash(rounds=5)" => fn -> Crypto.simple_hash(crypto_data, 5) end,
      "xor_brute_force" => fn ->
        Crypto.xor_brute_force_single_byte(String.slice(crypto_data, 0, 20))
      end,
      "calculate_checksums(iter=10)" => fn -> Crypto.calculate_checksums(crypto_data, 10) end
    })
  end

  @doc """
  Quick benchmark of mathematical functions only.
  """
  def benchmark_mathematical do
    Benchee.run(%{
      "fibonacci(20)" => fn -> Mathematical.fibonacci(20) end,
      "fibonacci(25)" => fn -> Mathematical.fibonacci(25) end,
      "fibonacci(30)" => fn -> Mathematical.fibonacci(30) end,
      "matrix_multiply(5x5)" => fn ->
        m = Mathematical.generate_matrix(5)
        Mathematical.matrix_multiply(m, m)
      end,
      "matrix_multiply(10x10)" => fn ->
        m = Mathematical.generate_matrix(10)
        Mathematical.matrix_multiply(m, m)
      end,
      "permutations(6 items)" => fn -> Mathematical.permutations([1, 2, 3, 4, 5, 6]) end,
      "prime_factorization(997)" => fn -> Mathematical.prime_factorization(997) end,
      "prime_factorization(12345)" => fn -> Mathematical.prime_factorization(12345) end
    })
  end

  @doc """
  Quick benchmark of sorting algorithms.
  """
  def benchmark_sorting do
    small_list = Sorting.generate_large_list(50)
    medium_list = Sorting.generate_large_list(200)

    Benchee.run(%{
      "bubble_sort(50)" => fn -> Sorting.bubble_sort(small_list) end,
      "bubble_sort(200)" => fn -> Sorting.bubble_sort(medium_list) end,
      "selection_sort(50)" => fn -> Sorting.selection_sort(small_list) end,
      "selection_sort(200)" => fn -> Sorting.selection_sort(medium_list) end,
      "insertion_sort(50)" => fn -> Sorting.insertion_sort(small_list) end,
      "insertion_sort(200)" => fn -> Sorting.insertion_sort(medium_list) end,
      "linear_search(1000)" => fn ->
        big_list = Sorting.generate_large_list(1000)
        Sorting.linear_search(big_list, 500)
      end
    })
  end

  @doc """
  Quick benchmark of graphics and simulation functions.
  """
  def benchmark_graphics do
    Benchee.run(%{
      "mandelbrot_grid(15x15)" => fn -> Graphics.mandelbrot_grid(15, 15, -2.0, 1.0, -1.5, 1.5) end,
      "mandelbrot_grid(25x25)" => fn -> Graphics.mandelbrot_grid(25, 25, -2.0, 1.0, -1.5, 1.5) end,
      "monte_carlo_pi(5000)" => fn -> Graphics.monte_carlo_pi(5000) end,
      "monte_carlo_pi(20000)" => fn -> Graphics.monte_carlo_pi(20000) end,
      "game_of_life(5 gen)" => fn ->
        grid = Graphics.generate_random_grid(20, 20)
        Graphics.game_of_life_generations(grid, 5)
      end,
      "game_of_life(15 gen)" => fn ->
        grid = Graphics.generate_random_grid(20, 20)
        Graphics.game_of_life_generations(grid, 15)
      end
    })
  end

  @doc """
  Quick benchmark of string processing functions.
  """
  def benchmark_strings do
    short_str = StringProcessing.generate_random_string(50)
    long_str = StringProcessing.generate_random_string(200)

    Benchee.run(%{
      "levenshtein(short)" => fn ->
        StringProcessing.levenshtein_distance(short_str, String.reverse(short_str))
      end,
      "levenshtein(long)" => fn ->
        StringProcessing.levenshtein_distance(long_str, String.reverse(long_str))
      end,
      "brute_force_search(short)" => fn ->
        StringProcessing.brute_force_search(short_str, String.slice(short_str, 5, 3))
      end,
      "brute_force_search(long)" => fn ->
        StringProcessing.brute_force_search(long_str, String.slice(long_str, 20, 5))
      end,
      "char_frequency_naive" => fn -> StringProcessing.char_frequency_naive(long_str) end,
      "longest_common_subseq" => fn ->
        StringProcessing.longest_common_subsequence(short_str, String.reverse(short_str))
      end
    })
  end

  @doc """
  Quick benchmark of crypto functions.
  """
  def benchmark_crypto do
    data = Crypto.generate_random_data(100)
    text = StringProcessing.generate_random_string(100)

    Benchee.run(%{
      "simple_hash(1 round)" => fn -> Crypto.simple_hash(data, 1) end,
      "simple_hash(5 rounds)" => fn -> Crypto.simple_hash(data, 5) end,
      "simple_md5_style" => fn -> Crypto.simple_md5_style(data) end,
      "caesar_all_shifts" => fn -> Crypto.caesar_cipher_all_shifts(String.slice(text, 0, 50)) end,
      "xor_brute_force" => fn -> Crypto.xor_brute_force_single_byte(String.slice(data, 0, 10)) end,
      "calculate_checksums" => fn -> Crypto.calculate_checksums(data, 5) end
    })
  end

  defp single_core() do
    :erlang.system_flag(:schedulers_online, 1)
  end

  defp multi_core() do
    :erlang.system_flag(:schedulers_online, :erlang.system_info(:logical_processors_available))
  end

  defp fixed_workload do
    # Prepare test data
    small_matrix = Mathematical.generate_matrix(10)
    large_list = Sorting.generate_large_list(1000)
    test_string = StringProcessing.generate_random_string(100)
    crypto_data = Crypto.generate_random_data(100)

    # Mathematical benchmarks
    Mathematical.fibonacci(25)
    Mathematical.matrix_multiply(small_matrix, small_matrix)
    Mathematical.prime_factorization(12345)
    Mathematical.permutations([1, 2, 3, 4, 5])
    Mathematical.gcd_naive(1234, 5678)
    Mathematical.power_naive(2, 20)

    # Sorting benchmarks
    Sorting.bubble_sort(Enum.take(large_list, 100))
    Sorting.selection_sort(Enum.take(large_list, 100))
    Sorting.linear_search(large_list, 500)
    Sorting.find_duplicates_naive(Enum.take(large_list, 100))

    # Graphics benchmarks
    Graphics.mandelbrot_grid(20, 20, -2.0, 1.0, -1.5, 1.5, 50)
    Graphics.monte_carlo_pi(10000)
    Graphics.game_of_life_generations(Graphics.generate_random_grid(15, 15), 10)

    # String processing benchmarks
    StringProcessing.levenshtein_distance(test_string, String.reverse(test_string))
    StringProcessing.brute_force_search(test_string, String.slice(test_string, 10, 5))
    StringProcessing.char_frequency_naive(test_string)
    StringProcessing.all_substrings(String.slice(test_string, 0, 20))

    # Crypto benchmarks
    Crypto.caesar_cipher_all_shifts(String.slice(test_string, 0, 50))
    Crypto.simple_hash(crypto_data, 5)
    <<bytes::20-bytes, _::binary>> = crypto_data
    Crypto.xor_brute_force_single_byte(bytes)
    Crypto.calculate_checksums(crypto_data, 10)
  end
end
