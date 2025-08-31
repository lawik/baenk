defmodule Baenk.Mathematical do
  @moduledoc """
  Mathematical and computational benchmark functions.
  These functions are intentionally inefficient to create CPU-intensive workloads.
  """

  @doc """
  Naive recursive Fibonacci implementation without memoization.
  Exponential time complexity makes it very CPU-intensive.
  """
  def fibonacci(n) when n <= 1, do: n
  def fibonacci(n), do: fibonacci(n - 1) + fibonacci(n - 2)

  @doc """
  Simple matrix multiplication using triple nested loops.
  O(n³) complexity gets expensive quickly with larger matrices.
  """
  def matrix_multiply(matrix_a, matrix_b) do
    rows_a = length(matrix_a)
    cols_a = length(Enum.at(matrix_a, 0))
    cols_b = length(Enum.at(matrix_b, 0))

    for i <- 0..(rows_a - 1) do
      for j <- 0..(cols_b - 1) do
        Enum.reduce(0..(cols_a - 1), 0, fn k, acc ->
          acc + Enum.at(Enum.at(matrix_a, i), k) * Enum.at(Enum.at(matrix_b, k), j)
        end)
      end
    end
  end

  @doc """
  Generate a square matrix of given size filled with random integers.
  """
  def generate_matrix(size) do
    for _i <- 1..size do
      for _j <- 1..size, do: :rand.uniform(100)
    end
  end

  @doc """
  Prime factorization using trial division.
  Tests divisibility by all numbers up to √n.
  """
  def prime_factorization(n) when n <= 1, do: []

  def prime_factorization(n) do
    do_factorize(n, 2, [])
  end

  defp do_factorize(1, _divisor, factors), do: Enum.reverse(factors)

  defp do_factorize(n, divisor, factors) when divisor * divisor > n do
    Enum.reverse([n | factors])
  end

  defp do_factorize(n, divisor, factors) do
    if rem(n, divisor) == 0 do
      do_factorize(div(n, divisor), divisor, [divisor | factors])
    else
      do_factorize(n, divisor + 1, factors)
    end
  end

  @doc """
  Generate all permutations of a list.
  Factorial growth makes it very CPU-intensive.
  """
  def permutations([]), do: [[]]

  def permutations(list) do
    for elem <- list,
        rest <- permutations(list -- [elem]) do
      [elem | rest]
    end
  end

  @doc """
  Calculate greatest common divisor using naive approach.
  Tests all numbers up to min(a,b) - much slower than Euclidean algorithm.
  """
  def gcd_naive(a, b) do
    min_val = min(abs(a), abs(b))

    Enum.reduce_while(min_val..1, 1, fn i, acc ->
      if rem(a, i) == 0 and rem(b, i) == 0 do
        {:halt, i}
      else
        {:cont, acc}
      end
    end)
  end

  @doc """
  Calculate a^n using repeated multiplication (naive approach).
  Simple loop but gets expensive with large exponents.
  """
  def power_naive(_base, 0), do: 1

  def power_naive(base, exponent) when exponent > 0 do
    Enum.reduce(1..exponent, 1, fn _, acc -> acc * base end)
  end
end
