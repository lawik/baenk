defmodule Baenk.Graphics do
  @moduledoc """
  Graphics and simulation benchmark functions.
  These functions simulate computationally intensive graphics and simulation algorithms.
  """

  @doc """
  Calculate the Mandelbrot set for a given complex number.
  Highly parallelizable but CPU-intensive with beautiful visual output.
  """
  def mandelbrot(c_real, c_imag, max_iterations \\ 100) do
    mandelbrot_iterate(0, 0, c_real, c_imag, 0, max_iterations)
  end

  defp mandelbrot_iterate(z_real, z_imag, c_real, c_imag, iteration, max_iterations) do
    z_real_squared = z_real * z_real
    z_imag_squared = z_imag * z_imag

    if z_real_squared + z_imag_squared > 4 or iteration >= max_iterations do
      iteration
    else
      new_z_real = z_real_squared - z_imag_squared + c_real
      new_z_imag = 2 * z_real * z_imag + c_imag
      mandelbrot_iterate(new_z_real, new_z_imag, c_real, c_imag, iteration + 1, max_iterations)
    end
  end

  @doc """
  Generate Mandelbrot set values for a grid of complex numbers.
  Returns a 2D list of iteration counts.
  """
  def mandelbrot_grid(width, height, x_min, x_max, y_min, y_max, max_iterations \\ 100) do
    x_step = (x_max - x_min) / width
    y_step = (y_max - y_min) / height

    for j <- 0..(height - 1) do
      for i <- 0..(width - 1) do
        c_real = x_min + i * x_step
        c_imag = y_min + j * y_step
        mandelbrot(c_real, c_imag, max_iterations)
      end
    end
  end

  @doc """
  Monte Carlo estimation of Pi by generating random points.
  More iterations = more CPU usage = better accuracy.
  """
  def monte_carlo_pi(iterations) do
    inside_circle =
      1..iterations
      |> Enum.reduce(0, fn _, acc ->
        # Random float between -1 and 1
        x = :rand.uniform() * 2 - 1
        y = :rand.uniform() * 2 - 1

        if x * x + y * y <= 1 do
          acc + 1
        else
          acc
        end
      end)

    4 * inside_circle / iterations
  end

  @doc """
  Conway's Game of Life simulation.
  Cellular automaton with simple rules but CPU usage scales with grid size.
  """
  def game_of_life_step(grid) do
    height = length(grid)
    width = length(Enum.at(grid, 0))

    for i <- 0..(height - 1) do
      for j <- 0..(width - 1) do
        current_cell = get_cell(grid, i, j)
        live_neighbors = count_live_neighbors(grid, i, j)

        cond do
          # Dies from underpopulation
          current_cell == 1 and live_neighbors < 2 -> 0
          # Lives on
          current_cell == 1 and live_neighbors in [2, 3] -> 1
          # Dies from overpopulation
          current_cell == 1 and live_neighbors > 3 -> 0
          # Becomes alive
          current_cell == 0 and live_neighbors == 3 -> 1
          true -> current_cell
        end
      end
    end
  end

  defp get_cell(grid, i, j) do
    height = length(grid)
    width = length(Enum.at(grid, 0))

    if i >= 0 and i < height and j >= 0 and j < width do
      grid |> Enum.at(i) |> Enum.at(j)
    else
      0
    end
  end

  defp count_live_neighbors(grid, i, j) do
    neighbors = [
      {i - 1, j - 1},
      {i - 1, j},
      {i - 1, j + 1},
      {i, j - 1},
      {i, j + 1},
      {i + 1, j - 1},
      {i + 1, j},
      {i + 1, j + 1}
    ]

    Enum.reduce(neighbors, 0, fn {ni, nj}, acc ->
      acc + get_cell(grid, ni, nj)
    end)
  end

  @doc """
  Run Conway's Game of Life for multiple generations.
  """
  def game_of_life_generations(initial_grid, generations) do
    Enum.reduce(1..generations, initial_grid, fn _, grid ->
      game_of_life_step(grid)
    end)
  end

  @doc """
  Generate a random Game of Life grid.
  """
  def generate_random_grid(width, height, alive_probability \\ 0.3) do
    for _i <- 1..height do
      for _j <- 1..width do
        if :rand.uniform() < alive_probability, do: 1, else: 0
      end
    end
  end

  @doc """
  Generate a glider pattern for Game of Life (classic moving pattern).
  """
  def generate_glider_grid(width, height) do
    grid = for _i <- 1..height, do: for(_j <- 1..width, do: 0)

    # Place glider pattern in top-left area
    grid
    |> put_in([Access.at(1), Access.at(2)], 1)
    |> put_in([Access.at(2), Access.at(3)], 1)
    |> put_in([Access.at(3), Access.at(1)], 1)
    |> put_in([Access.at(3), Access.at(2)], 1)
    |> put_in([Access.at(3), Access.at(3)], 1)
  end

  @doc """
  Ray-sphere intersection calculation.
  Simulates basic ray tracing mathematics.
  """
  def ray_sphere_intersection(ray_origin, ray_direction, sphere_center, sphere_radius) do
    # Vector from ray origin to sphere center
    oc = subtract_vectors(ray_origin, sphere_center)

    # Quadratic equation coefficients
    a = dot_product(ray_direction, ray_direction)
    b = 2.0 * dot_product(oc, ray_direction)
    c = dot_product(oc, oc) - sphere_radius * sphere_radius

    discriminant = b * b - 4 * a * c

    if discriminant < 0 do
      {:miss}
    else
      sqrt_discriminant = :math.sqrt(discriminant)
      t1 = (-b - sqrt_discriminant) / (2 * a)
      t2 = (-b + sqrt_discriminant) / (2 * a)
      {:hit, t1, t2}
    end
  end

  defp subtract_vectors({x1, y1, z1}, {x2, y2, z2}) do
    {x1 - x2, y1 - y2, z1 - z2}
  end

  defp dot_product({x1, y1, z1}, {x2, y2, z2}) do
    x1 * x2 + y1 * y2 + z1 * z2
  end

  @doc """
  Simple ray tracing for multiple spheres.
  CPU-intensive when casting many rays through many spheres.
  """
  def simple_ray_trace(ray_origin, ray_direction, spheres) do
    spheres
    |> Enum.map(fn {center, radius} ->
      ray_sphere_intersection(ray_origin, ray_direction, center, radius)
    end)
    |> Enum.filter(fn result -> elem(result, 0) == :hit end)
    |> Enum.map(fn {:hit, t1, t2} -> min(t1, t2) end)
    |> case do
      [] -> {:miss}
      distances -> {:hit, Enum.min(distances)}
    end
  end
end
