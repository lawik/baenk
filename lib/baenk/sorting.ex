defmodule Baenk.Sorting do
  @moduledoc """
  Sorting and searching benchmark functions.
  These functions use inefficient algorithms to create CPU-intensive workloads.
  """

  @doc """
  Bubble sort implementation with O(n²) complexity.
  Simple logic but terrible performance on large datasets.
  """
  def bubble_sort([]), do: []
  def bubble_sort([x]), do: [x]

  def bubble_sort(list) do
    new_list = bubble_pass(list)

    if new_list == list do
      list
    else
      bubble_sort(new_list)
    end
  end

  defp bubble_pass([]), do: []
  defp bubble_pass([x]), do: [x]

  defp bubble_pass([x, y | rest]) when x > y do
    [y | bubble_pass([x | rest])]
  end

  defp bubble_pass([x, y | rest]) do
    [x | bubble_pass([y | rest])]
  end

  @doc """
  Selection sort implementation with O(n²) complexity.
  Finds minimum element and swaps it to the front repeatedly.
  """
  def selection_sort([]), do: []

  def selection_sort(list) do
    min_element = Enum.min(list)
    remaining = List.delete(list, min_element)
    [min_element | selection_sort(remaining)]
  end

  @doc """
  Linear search through unsorted data.
  O(n) search that becomes CPU-intensive with millions of elements.
  """
  def linear_search([], _target), do: nil

  def linear_search([head | tail], target) do
    if head == target do
      0
    else
      case linear_search(tail, target) do
        nil -> nil
        index -> index + 1
      end
    end
  end

  @doc """
  Linear search that returns all indices where target is found.
  More CPU-intensive as it searches the entire list.
  """
  def linear_search_all(list, target) do
    list
    |> Enum.with_index()
    |> Enum.filter(fn {element, _index} -> element == target end)
    |> Enum.map(fn {_element, index} -> index end)
  end

  @doc """
  Generate a large unsorted list for search benchmarks.
  """
  def generate_large_list(size) do
    for _i <- 1..size, do: :rand.uniform(size * 2)
  end

  @doc """
  Generate a reverse-sorted list (worst case for many algorithms).
  """
  def generate_reverse_sorted_list(size) do
    Enum.to_list(size..1)
  end

  @doc """
  Find all duplicates in a list using nested loops.
  O(n²) complexity makes it very inefficient.
  """
  def find_duplicates_naive(list) do
    find_duplicates_naive(list, [])
  end

  defp find_duplicates_naive([], duplicates), do: Enum.uniq(duplicates)

  defp find_duplicates_naive([head | tail], duplicates) do
    new_duplicates =
      case linear_search(tail, head) do
        nil -> duplicates
        _index -> [head | duplicates]
      end

    find_duplicates_naive(tail, new_duplicates)
  end

  @doc """
  Insertion sort with O(n²) complexity.
  Builds sorted list by inserting each element in correct position.
  """
  def insertion_sort([]), do: []
  def insertion_sort([x]), do: [x]

  def insertion_sort([head | tail]) do
    sorted_tail = insertion_sort(tail)
    insert_sorted(head, sorted_tail)
  end

  defp insert_sorted(element, []), do: [element]

  defp insert_sorted(element, [head | tail]) when element <= head do
    [element, head | tail]
  end

  defp insert_sorted(element, [head | tail]) do
    [head | insert_sorted(element, tail)]
  end
end
