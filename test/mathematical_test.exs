defmodule Baenk.MathematicalTest do
  use ExUnit.Case
  doctest Baenk.Mathematical

  alias Baenk.Mathematical

  describe "fibonacci/1" do
    test "returns 0 for fibonacci(0)" do
      assert Mathematical.fibonacci(0) == 0
    end

    test "returns 1 for fibonacci(1)" do
      assert Mathematical.fibonacci(1) == 1
    end

    test "returns correct values for small numbers" do
      assert Mathematical.fibonacci(2) == 1
      assert Mathematical.fibonacci(3) == 2
      assert Mathematical.fibonacci(4) == 3
      assert Mathematical.fibonacci(5) == 5
      assert Mathematical.fibonacci(6) == 8
    end

    test "handles larger numbers" do
      assert Mathematical.fibonacci(10) == 55
      assert Mathematical.fibonacci(15) == 610
    end
  end

  describe "matrix_multiply/2" do
    test "multiplies 2x2 matrices correctly" do
      matrix_a = [[1, 2], [3, 4]]
      matrix_b = [[5, 6], [7, 8]]
      expected = [[19, 22], [43, 50]]

      assert Mathematical.matrix_multiply(matrix_a, matrix_b) == expected
    end

    test "multiplies 3x3 matrices correctly" do
      matrix_a = [[1, 2, 3], [4, 5, 6], [7, 8, 9]]
      matrix_b = [[1, 0, 0], [0, 1, 0], [0, 0, 1]]

      # Multiplying by identity matrix should return original
      assert Mathematical.matrix_multiply(matrix_a, matrix_b) == matrix_a
    end
  end

  describe "generate_matrix/1" do
    test "generates matrix of correct size" do
      matrix = Mathematical.generate_matrix(3)
      assert length(matrix) == 3
      assert length(Enum.at(matrix, 0)) == 3
      assert length(Enum.at(matrix, 1)) == 3
      assert length(Enum.at(matrix, 2)) == 3
    end

    test "generates matrix with integer values" do
      matrix = Mathematical.generate_matrix(2)

      Enum.each(matrix, fn row ->
        Enum.each(row, fn cell ->
          assert is_integer(cell)
          assert cell >= 1 and cell <= 100
        end)
      end)
    end
  end

  describe "prime_factorization/1" do
    test "handles edge cases" do
      assert Mathematical.prime_factorization(0) == []
      assert Mathematical.prime_factorization(1) == []
    end

    test "factorizes prime numbers" do
      assert Mathematical.prime_factorization(2) == [2]
      assert Mathematical.prime_factorization(3) == [3]
      assert Mathematical.prime_factorization(7) == [7]
      assert Mathematical.prime_factorization(11) == [11]
    end

    test "factorizes composite numbers" do
      assert Mathematical.prime_factorization(4) == [2, 2]
      assert Mathematical.prime_factorization(6) == [2, 3]
      assert Mathematical.prime_factorization(12) == [2, 2, 3]
      assert Mathematical.prime_factorization(30) == [2, 3, 5]
    end

    test "factorizes larger numbers" do
      assert Mathematical.prime_factorization(60) == [2, 2, 3, 5]
      assert Mathematical.prime_factorization(100) == [2, 2, 5, 5]
    end
  end

  describe "permutations/1" do
    test "handles empty list" do
      assert Mathematical.permutations([]) == [[]]
    end

    test "handles single element" do
      assert Mathematical.permutations([1]) == [[1]]
    end

    test "handles two elements" do
      result = Mathematical.permutations([1, 2])
      assert length(result) == 2
      assert [1, 2] in result
      assert [2, 1] in result
    end

    test "handles three elements" do
      result = Mathematical.permutations([1, 2, 3])
      assert length(result) == 6
      # Should have all 3! = 6 permutations
      expected = [
        [1, 2, 3],
        [1, 3, 2],
        [2, 1, 3],
        [2, 3, 1],
        [3, 1, 2],
        [3, 2, 1]
      ]

      Enum.each(expected, fn perm -> assert perm in result end)
    end
  end

  describe "gcd_naive/2" do
    test "handles basic cases" do
      assert Mathematical.gcd_naive(12, 18) == 6
      assert Mathematical.gcd_naive(48, 18) == 6
      assert Mathematical.gcd_naive(7, 3) == 1
    end

    test "handles when numbers are equal" do
      assert Mathematical.gcd_naive(5, 5) == 5
      assert Mathematical.gcd_naive(12, 12) == 12
    end

    test "handles when one number divides the other" do
      assert Mathematical.gcd_naive(12, 24) == 12
      assert Mathematical.gcd_naive(15, 45) == 15
    end

    test "handles negative numbers" do
      assert Mathematical.gcd_naive(-12, 18) == 6
      assert Mathematical.gcd_naive(12, -18) == 6
      assert Mathematical.gcd_naive(-12, -18) == 6
    end
  end

  describe "power_naive/2" do
    test "handles zero exponent" do
      assert Mathematical.power_naive(5, 0) == 1
      assert Mathematical.power_naive(100, 0) == 1
    end

    test "handles positive exponents" do
      assert Mathematical.power_naive(2, 3) == 8
      assert Mathematical.power_naive(3, 4) == 81
      assert Mathematical.power_naive(5, 2) == 25
    end

    test "handles base cases" do
      assert Mathematical.power_naive(1, 10) == 1
      assert Mathematical.power_naive(10, 1) == 10
    end

    test "handles larger calculations" do
      assert Mathematical.power_naive(2, 10) == 1024
      assert Mathematical.power_naive(3, 5) == 243
    end
  end
end
