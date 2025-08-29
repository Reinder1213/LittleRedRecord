defmodule LittleRedRecord.Collections.Collections do
  @moduledoc """
  The Collections context.
  """

  import Ecto.Query, warn: false
  alias LittleRedRecord.Repo
  alias LittleRedRecord.Collections.Collection

  @doc """
  Gets collections by various criteria using Flop filtering.
  """
  def get_by(params \\ %{}) do
    Collection
    |> Flop.validate_and_run(params, for: Collection)
  end
end
