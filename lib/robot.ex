defmodule ToyRobot.Robot do
  defstruct north: 0, east: 0, facing: :north

  @doc """
    Turns the robot right
    ## Examples
      iex> alias ToyRobot.Robot
      ToyRobot.Robot
      iex> robot = %ToyRobot.Robot{facing: :north}
      %ToyRobot.Robot{facing: :north}
      iex> robot |> Robot.turn_right
      %ToyRobot.Robot{facing: :east}
  """
  def turn_right(%ToyRobot.Robot{facing: facing} = robot) do
    new_facing =
      case facing do
        :north -> :east
        :south -> :west
        :east -> :south
        :west -> :north
      end

    robot |> Map.put(:facing, new_facing)
  end

  @doc """
    Turns the robot left
    ## Examples
      iex> alias ToyRobot.Robot
      ToyRobot.Robot
      iex> robot = %ToyRobot.Robot{facing: :north}
      %ToyRobot.Robot{facing: :north}
      iex> robot |> Robot.turn_left
      %ToyRobot.Robot{facing: :west}
  """
  def turn_left(%ToyRobot.Robot{facing: facing} = robot) do
    new_facing =
      case facing do
        :north -> :west
        :south -> :east
        :east -> :north
        :west -> :south
      end

    robot |> Map.put(:facing, new_facing)
  end

  @doc """
    Moves the robot to direction it is facing
    ## Examples
      iex> alias ToyRobot.Robot
      ToyRobot.Robot
      iex> robot = %ToyRobot.Robot{north: 0, facing: :north}
      %ToyRobot.Robot{north: 0, east: 0, facing: :north}
      iex> robot |> Robot.move
      %ToyRobot.Robot{north: 1, east: 0, facing: :north}
  """
  def move(%ToyRobot.Robot{facing: facing} = robot) do
    case facing do
      :north -> robot |> move_north
      :south -> robot |> move_south
      :east -> robot |> move_east
      :west -> robot |> move_west
    end
  end

  @doc """
    Moves the robot EAST one space

    ## Examples
      iex> alias ToyRobot.Robot
      ToyRobot.Robot
      iex> robot = %ToyRobot.Robot{east: 0, facing: :east}
      %ToyRobot.Robot{east: 0, facing: :east}
      iex> robot |> Robot.move_east
      %ToyRobot.Robot{east: 1, facing: :east}
      iex> robot |> Robot.move_east |> Robot.move_east |> Robot.move_east
      %ToyRobot.Robot{east: 3, facing: :east}
  """
  def move_east(robot) do
    %ToyRobot.Robot{robot | east: robot.east + 1}
  end

  @doc """
    Moves the robot WEST one space

    ## Examples
      iex> alias ToyRobot.Robot
      ToyRobot.Robot
      iex> robot = %ToyRobot.Robot{east: 0, facing: :east}
      %ToyRobot.Robot{east: 0, facing: :east}
      iex> robot |> Robot.move_west
      %ToyRobot.Robot{east: -1, north: 0, facing: :east}
      iex> robot |> Robot.move_west |> Robot.move_west |> Robot.move_west
      %ToyRobot.Robot{east: -3, north: 0, facing: :east}
  """
  def move_west(robot) do
    %ToyRobot.Robot{robot | east: robot.east - 1}
  end

  @doc """
    Moves the robot NORTH one space

    ## Examples
      iex> alias ToyRobot.Robot
      ToyRobot.Robot
      iex> robot = %ToyRobot.Robot{north: 0, facing: :north}
      %ToyRobot.Robot{north: 0, facing: :north}
      iex> robot |> Robot.move_north
      %ToyRobot.Robot{north: 1, facing: :north}
      iex> robot |> Robot.move_north |> Robot.move_north |> Robot.move_north
      %ToyRobot.Robot{north: 3, facing: :north}
  """
  def move_north(robot) do
    %ToyRobot.Robot{robot | north: robot.north + 1}
  end

  @doc """
    Moves the robot SOUTH one space

    ## Examples
      iex> alias ToyRobot.Robot
      ToyRobot.Robot
      iex> robot = %ToyRobot.Robot{north: 0, facing: :south}
      %ToyRobot.Robot{north: 0, facing: :south}
      iex> robot |> Robot.move_south
      %ToyRobot.Robot{north: -1, facing: :south}
      iex> robot |> Robot.move_south |> Robot.move_south |> Robot.move_south
      %ToyRobot.Robot{north: -3, facing: :south}
  """
  def move_south(robot) do
    %ToyRobot.Robot{robot | north: robot.north - 1}
  end
end
