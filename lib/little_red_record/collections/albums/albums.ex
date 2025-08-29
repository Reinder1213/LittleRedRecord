defmodule LittleRedRecord.Collections.Albums do
  @moduledoc """
  The Albums context.
  """

  import Ecto.Query, warn: false
  alias LittleRedRecord.Repo
  alias LittleRedRecord.Collections.Album

    @doc """
  Returns the list of albums with Flop filtering and pagination.
  Supports filtering by tag_ids using Flop's join fields.
  """
  def list(params \\ %{}) do
    Album
    |> Flop.validate_and_run(params, for: Album)
  end

  @doc """
  Gets albums by various criteria using Flop filtering.
  Supports filtering by id, title, is_wishlist, artist, and tag_ids.
  Also supports text search on title and artist fields.
  """
  def get_by(params \\ %{}) do
    Album
    |> Flop.validate_and_run(params, for: Album)
  end

  @doc """
  Gets albums filtered by tags (by tag names).
  """
  def get_by_tags(tag_names, params \\ %{}) when is_list(tag_names) do
    Album
    |> join(:inner, [album], tag in assoc(album, :tags))
    |> where([album, tag], tag.name in ^tag_names)
    |> Flop.validate_and_run(params, for: Album)
  end

  @doc """
  Creates an album, associating only existing tags by their IDs.
  Pass a list of tag UUIDs as `tag_ids` in attrs.
  """
  def create_album(attrs \\ %{}) do
    %Album{}
    |> Album.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates an album, associating only existing tags by their IDs.
  Pass a list of tag UUIDs as `tag_ids` in attrs.
  """
  def update_album(%Album{} = album, attrs) do
    album
    |> Album.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes an album.
  """
  def delete_album(%Album{} = album) do
    Repo.delete(album)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking album changes.
  """
  def change_album(%Album{} = album, attrs \\ %{}) do
    Album.changeset(album, attrs)
  end
end
