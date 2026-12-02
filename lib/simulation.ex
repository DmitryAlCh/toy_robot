defmodule ToyRobot.Simulation do
  defstruct [:table, :robot]
  alias(ToyRobot.{Robot, Simulation, Table})

  @doc """
    Simulates placing a robot on a table
    
    ## Examples
    When the robot is place in a valid position
      iex> alias ToyRobot.{Robot, Table, Simulation}
      [ToyRobot.Robot, ToyRobot.Table, ToyRobot.Simulation]
      iex> table = %Table{north_boundary: 4, east_boundary: 4}
      %Table{north_boundary: 4, east_boundary: 4}
      iex> Simulation.place(table, %{north: 0, east: 0, facing: :north})
      {
        :ok, 
        %Simulation{
          table: table,
          robot: %Robot{north: 0, east: 0, facing: :north}
        }
      }
      iex> Simulation.place(table, %{north: 6, east: 0, facing: :north})
      {
        :error, 
        :invalid_placement
      }
  """
  def place(table, placement) do
    if table |> Table.valid_position?(placement) do
      {
        :ok,
        %__MODULE__{
          table: table,
          robot: struct(Robot, placement)
        }
      }
    else
      {:error, :invalid_placement}
    end
  end

  @doc """
  Moves the robot forward one space in direction that it is facing, unless position is past the boundaries of the table

  ## Examples
  ### a valid move

    iex> alias ToyRobot.{Robot, Table, Simulation}
    [ToyRobot.Robot, ToyRobot.Table, ToyRobot.Simulation]
    iex> table = %Table{north_boundary: 4, east_boundary: 4}
    %Table{north_boundary: 4, east_boundary: 4}
    iex> simulation = %Simulation{
    ...> table: table, 
    ...> robot: %Robot{north: 0, east: 0, facing: :north}
    ...> }
    iex> simulation |> Simulation.move
    {:ok, %Simulation{table: table, robot: %Robot{north: 1, east: 0, facing: :north}}}

  ### an invalid move
    iex> alias ToyRobot.{Robot, Table, Simulation}
    [ToyRobot.Robot, ToyRobot.Table, ToyRobot.Simulation]
    iex> table = %Table{north_boundary: 4, east_boundary: 4}
    %Table{north_boundary: 4, east_boundary: 4}
    iex> simulation = %Simulation{
    ...> table: table, 
    ...> robot: %Robot{north: 4, east: 0, facing: :north}
    ...> }
    iex> simulation |> Simulation.move
    {:error, :at_the_boundary}

  """
  def move(%Simulation{robot: robot, table: table} = simulation) do
    with moved_robot <- robot |> Robot.move(),
         true <- table |> Table.valid_position?(moved_robot) do
      {
        :ok,
        %{simulation | robot: moved_robot}
      }
    else
      false -> {:error, :at_the_boundary}
    end
  end

  @doc """
    Turns the robot left

    ## Examples
      iex> alias ToyRobot.{Robot, Table, Simulation}
      [ToyRobot.Robot, ToyRobot.Table, ToyRobot.Simulation]
      iex> table = %Table{north_boundary: 4, east_boundary: 4}
      %Table{north_boundary: 4, east_boundary: 4}
      iex> simulation = %Simulation{
      ...> table: table,
      ...> robot: %Robot{north: 0, east: 0, facing: :north}
      ...> }
      iex> simulation |> Simulation.turn_left
      {:ok, %Simulation{
        table: table,
        robot: %Robot{north: 0, east: 0, facing: :west}  
      }
      }
  """
  def turn_left(%Simulation{robot: robot} = simulation) do
    {:ok, %{simulation | robot: robot |> Robot.turn_left()}}
  end

  @doc """
    Turns the robot right

    ## Examples
      iex> alias ToyRobot.{Robot, Table, Simulation}
      [ToyRobot.Robot, ToyRobot.Table, ToyRobot.Simulation]
      iex> table = %Table{north_boundary: 4, east_boundary: 4}
      %Table{north_boundary: 4, east_boundary: 4}
      iex> simulation = %Simulation{
      ...> table: table,
      ...> robot: %Robot{north: 0, east: 0, facing: :north}
      ...> }
      iex> simulation |> Simulation.turn_right
      {:ok, %Simulation{
        table: table,
        robot: %Robot{north: 0, east: 0, facing: :east}  
      }
      }
  """
  def turn_right(%Simulation{robot: robot} = simulation) do
    {:ok, %{simulation | robot: robot |> Robot.turn_right()}}
  end

  @doc """
    Reports the robot's position

    ## Examples
      iex> alias ToyRobot.{Robot, Table, Simulation}
      [ToyRobot.Robot, ToyRobot.Table, ToyRobot.Simulation]
      iex> table = %Table{north_boundary: 4, east_boundary: 4}
      %Table{north_boundary: 4, east_boundary: 4}
      iex> simulation = %Simulation{
      ...> table: table,
      ...> robot: %Robot{north: 0, east: 0, facing: :north}
      ...> }
      iex> simulation |> Simulation.report
      %Robot{north: 0, east: 0, facing: :north}  
  """
  def report(%Simulation{robot: robot} = simulation) do
    robot
  end
end
