defmodule Baenk.Crypto do
  @moduledoc """
  Cryptographic and hashing benchmark functions.
  These functions implement simple cryptographic algorithms to create CPU-intensive workloads.
  """

  @doc """
  Simple hash function using polynomial rolling hash.
  Can be made arbitrarily CPU-intensive with multiple hash rounds.
  """
  def simple_hash(data, rounds \\ 1) do
    bytes = :binary.bin_to_list(data)

    Enum.reduce(1..rounds, 0, fn _, acc ->
      polynomial_hash(bytes, acc)
    end)
  end

  defp polynomial_hash(bytes, initial_value) do
    base = 31
    mod_val = 1_000_000_007

    Enum.reduce(bytes, initial_value, fn byte, acc ->
      rem(acc * base + byte, mod_val)
    end)
  end

  @doc """
  Calculate MD5-style hash using simple bit operations.
  Not cryptographically secure but CPU-intensive.
  """
  def simple_md5_style(data) do
    bytes = :binary.bin_to_list(data)

    # Initialize hash values (simplified MD5 initialization)
    h0 = 0x67452301
    h1 = 0xEFCDAB89
    h2 = 0x98BADCFE
    h3 = 0x10325476

    process_md5_blocks(bytes, h0, h1, h2, h3)
  end

  defp process_md5_blocks([], h0, h1, h2, h3) do
    # Combine final hash values
    <<h0::32, h1::32, h2::32, h3::32>>
    |> Base.encode16(case: :lower)
  end

  defp process_md5_blocks(bytes, h0, h1, h2, h3) do
    {block, remaining} = take_block(bytes, 64)

    # Simplified MD5-style rounds
    {new_h0, new_h1, new_h2, new_h3} = md5_rounds(block, h0, h1, h2, h3)

    process_md5_blocks(remaining, new_h0, new_h1, new_h2, new_h3)
  end

  defp take_block(bytes, size) when length(bytes) >= size do
    {Enum.take(bytes, size), Enum.drop(bytes, size)}
  end

  defp take_block(bytes, size) do
    # Pad remaining bytes
    padded = bytes ++ Enum.map(1..(size - length(bytes)), fn _ -> 0 end)
    {padded, []}
  end

  defp md5_rounds(block, h0, h1, h2, h3) do
    # Simplified MD5-style transformation
    Enum.reduce(block, {h0, h1, h2, h3}, fn byte, {a, b, c, d} ->
      # Simple bit operations similar to MD5
      f = Bitwise.bor(Bitwise.band(b, c), Bitwise.band(Bitwise.bnot(b), d))
      # MD5 constant
      temp = a + f + byte + 0xD76AA478
      temp = Bitwise.band(temp, 0xFFFFFFFF)

      # Rotate left by 7 positions (simplified)
      rotated = Bitwise.bor(Bitwise.bsl(temp, 7), Bitwise.bsr(temp, 25))
      rotated = Bitwise.band(rotated, 0xFFFFFFFF)

      new_a = Bitwise.band(rotated + b, 0xFFFFFFFF)

      {d, new_a, b, c}
    end)
  end

  @doc """
  Caesar cipher encryption with all 26 possible shifts.
  Simple logic with predictable CPU usage.
  """
  def caesar_cipher_all_shifts(text) do
    for shift <- 1..26 do
      {shift, caesar_cipher(text, shift)}
    end
  end

  @doc """
  Caesar cipher with a specific shift value.
  """
  def caesar_cipher(text, shift) do
    text
    |> String.graphemes()
    |> Enum.map(&shift_char(&1, shift))
    |> Enum.join()
  end

  defp shift_char(char, shift) do
    cond do
      char >= "A" and char <= "Z" ->
        base = ?A
        shifted = rem((String.to_charlist(char) |> hd()) - base + shift, 26)
        List.to_string([base + shifted])

      char >= "a" and char <= "z" ->
        base = ?a
        shifted = rem((String.to_charlist(char) |> hd()) - base + shift, 26)
        List.to_string([base + shifted])

      true ->
        char
    end
  end

  @doc """
  Brute force Caesar cipher decryption by trying all shifts.
  Can extend to more complex substitution ciphers.
  """
  def caesar_brute_force(ciphertext) do
    for shift <- 1..26 do
      decrypted = caesar_cipher(ciphertext, 26 - shift)
      {shift, decrypted}
    end
  end

  @doc """
  Simple substitution cipher with a given key.
  More complex than Caesar but still straightforward.
  """
  def substitution_cipher(text, key) do
    alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"

    if String.length(key) != 26 do
      raise "Key must be exactly 26 characters long"
    end

    mapping =
      alphabet
      |> String.graphemes()
      |> Enum.zip(String.graphemes(key))
      |> Map.new()

    text
    |> String.upcase()
    |> String.graphemes()
    |> Enum.map(fn char -> Map.get(mapping, char, char) end)
    |> Enum.join()
  end

  @doc """
  Generate all possible substitution cipher keys (factorial complexity).
  Extremely CPU-intensive due to 26! permutations.
  """
  def generate_substitution_keys(alphabet \\ "ABCDEFGHIJKLMNOPQRSTUVWXYZ") do
    alphabet
    |> String.graphemes()
    |> permutations()
    |> Enum.map(&Enum.join/1)
  end

  defp permutations([]), do: [[]]

  defp permutations(list) do
    for elem <- list, rest <- permutations(list -- [elem]) do
      [elem | rest]
    end
  end

  @doc """
  XOR cipher with a repeating key.
  Simple but effective encryption method.
  """
  def xor_cipher(data, key) when is_binary(data) and is_binary(key) do
    data_bytes = :binary.bin_to_list(data)
    key_bytes = :binary.bin_to_list(key)
    key_length = length(key_bytes)

    encrypted_bytes =
      data_bytes
      |> Enum.with_index()
      |> Enum.map(fn {byte, index} ->
        key_byte = Enum.at(key_bytes, rem(index, key_length))
        Bitwise.bxor(byte, key_byte)
      end)

    :binary.list_to_bin(encrypted_bytes)
  end

  @doc """
  Brute force XOR cipher with single-byte key.
  Tries all 256 possible byte values.
  """
  def xor_brute_force_single_byte(ciphertext) do
    for key_byte <- 0..255 do
      key = <<key_byte>>
      decrypted = xor_cipher(ciphertext, key)
      {key_byte, decrypted}
    end
  end

  @doc """
  Simple checksum calculation using various methods.
  Can be made more CPU-intensive with multiple iterations.
  """
  def calculate_checksums(data, iterations \\ 1) do
    bytes = :binary.bin_to_list(data)

    Enum.reduce(1..iterations, %{}, fn _, _acc ->
      %{
        simple_sum: simple_sum_checksum(bytes),
        xor_checksum: xor_checksum(bytes),
        rotating_checksum: rotating_checksum(bytes),
        polynomial_checksum: polynomial_checksum(bytes)
      }
    end)
  end

  defp simple_sum_checksum(bytes) do
    Enum.reduce(bytes, 0, fn byte, acc -> acc + byte end)
  end

  defp xor_checksum(bytes) do
    Enum.reduce(bytes, 0, fn byte, acc -> Bitwise.bxor(acc, byte) end)
  end

  defp rotating_checksum(bytes) do
    Enum.reduce(bytes, 0, fn byte, acc ->
      # Rotate left and XOR
      rotated = Bitwise.bor(Bitwise.bsl(acc, 1), Bitwise.bsr(acc, 31))
      Bitwise.bxor(rotated, byte)
    end)
  end

  defp polynomial_checksum(bytes) do
    # CRC-32 polynomial
    polynomial = 0x04C11DB7

    Enum.reduce(bytes, 0, fn byte, acc ->
      temp = Bitwise.bxor(acc, Bitwise.bsl(byte, 24))

      Enum.reduce(0..7, temp, fn _, bit_acc ->
        if Bitwise.band(bit_acc, 0x80000000) != 0 do
          Bitwise.bxor(Bitwise.bsl(bit_acc, 1), polynomial)
        else
          Bitwise.bsl(bit_acc, 1)
        end
        |> Bitwise.band(0xFFFFFFFF)
      end)
    end)
  end

  @doc """
  Password strength testing by attempting various attacks.
  CPU-intensive due to multiple hash calculations.
  """
  def password_strength_test(password) do
    common_passwords = [
      "password",
      "123456",
      "password123",
      "admin",
      "qwerty",
      "letmein",
      "welcome",
      "monkey",
      "dragon",
      "master"
    ]

    dictionary_attack = Enum.member?(common_passwords, String.downcase(password))

    # Simulate hash cracking attempts
    hash_attempts = simulate_hash_cracking(password, 1000)

    %{
      length: String.length(password),
      has_uppercase: String.match?(password, ~r/[A-Z]/),
      has_lowercase: String.match?(password, ~r/[a-z]/),
      has_digits: String.match?(password, ~r/\d/),
      has_symbols: String.match?(password, ~r/[^A-Za-z0-9]/),
      dictionary_attack_vulnerable: dictionary_attack,
      estimated_crack_time: hash_attempts
    }
  end

  defp simulate_hash_cracking(password, attempts) do
    target_hash = simple_hash(password, 5)

    # Simulate brute force attempts
    Enum.reduce_while(1..attempts, 0, fn attempt, _acc ->
      candidate = "attempt#{attempt}"
      candidate_hash = simple_hash(candidate, 5)

      if candidate_hash == target_hash do
        {:halt, attempt}
      else
        {:cont, attempt}
      end
    end)
  end

  @doc """
  Generate random data for cryptographic benchmarks.
  """
  def generate_random_data(size) do
    for _i <- 1..size do
      :rand.uniform(256) - 1
    end
    |> :binary.list_to_bin()
  end

  @doc """
  Benchmark multiple hash functions on the same data.
  """
  def hash_benchmark(data, iterations \\ 100) do
    Enum.reduce(1..iterations, %{}, fn _, _acc ->
      %{
        simple_hash: simple_hash(data, 3),
        md5_style: simple_md5_style(data),
        checksums: calculate_checksums(data),
        polynomial_hash: simple_hash(data, 1)
      }
    end)
  end
end
