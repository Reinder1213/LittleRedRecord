defmodule LittleRedRecord.Collections.Ownerships do
  @moduledoc """
  The Ownerships context.
  """

  import Ecto.Query, warn: false
  alias LittleRedRecord.Repo
  alias LittleRedRecord.Collections.Ownership

  @doc """
  Gets ownerships by various criteria using Flop filtering.
  """
  def get_by(params \\ %{}) do
    Ownership
    |> Flop.validate_and_run(params, for: Ownership)
  end
end
