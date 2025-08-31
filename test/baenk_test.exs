defmodule BaenkTest do
  use ExUnit.Case
  doctest Baenk

  describe "benchmark suite functions" do
    test "run_benchmark_suite/0 exists and is callable" do
      # We don't want to run the full benchmark in tests, just verify it exists
      assert function_exported?(Baenk, :run_benchmark_suite, 0)
    end

    test "benchmark_mathematical/0 exists and is callable" do
      assert function_exported?(Baenk, :benchmark_mathematical, 0)
    end

    test "benchmark_sorting/0 exists and is callable" do
      assert function_exported?(Baenk, :benchmark_sorting, 0)
    end

    test "benchmark_graphics/0 exists and is callable" do
      assert function_exported?(Baenk, :benchmark_graphics, 0)
    end

    test "benchmark_strings/0 exists and is callable" do
      assert function_exported?(Baenk, :benchmark_strings, 0)
    end

    test "benchmark_crypto/0 exists and is callable" do
      assert function_exported?(Baenk, :benchmark_crypto, 0)
    end
  end

  describe "module aliases" do
    test "can access Mathematical module functions" do
      result = Baenk.Mathematical.fibonacci(5)
      assert result == 5
    end

    test "can access Sorting module functions" do
      result = Baenk.Sorting.bubble_sort([3, 1, 2])
      assert result == [1, 2, 3]
    end

    test "can access Graphics module functions" do
      result = Baenk.Graphics.monte_carlo_pi(100)
      assert is_float(result)
      assert result > 0
    end

    test "can access StringProcessing module functions" do
      result = Baenk.StringProcessing.levenshtein_distance("cat", "bat")
      assert result == 1
    end

    test "can access Crypto module functions" do
      result = Baenk.Crypto.caesar_cipher("ABC", 1)
      assert result == "BCD"
    end
  end
end
