defmodule LittleRedRecord.Collections.Artists do
  @moduledoc """
  The Artists context.
  """

  import Ecto.Query, warn: false
  alias LittleRedRecord.Repo
  alias LittleRedRecord.Collections.Artist

  @doc """
  Gets artists by various criteria using Flop filtering.
  """
  def get_by(params \\ %{}) do
    Artist
    |> Flop.validate_and_run(params, for: Artist)
  end
end
