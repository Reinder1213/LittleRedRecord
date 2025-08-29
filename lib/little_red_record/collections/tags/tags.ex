defmodule LittleRedRecord.Collections.Tags do
  @moduledoc """
  The Tags context.
  """

  import Ecto.Query, warn: false
  alias LittleRedRecord.Repo
  alias LittleRedRecord.Collections.Tag

  @doc """
  Gets tags by various criteria using Flop filtering.
  """
  def get_by(params \\ %{}) do
    Tag
    |> Flop.validate_and_run(params, for: Tag)
  end
end
