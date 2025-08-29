defmodule LittleRedRecord.Collections.Album do
  use Ecto.Schema
  import Ecto.Changeset

  @derive {Flop.Schema,
           filterable: [:id, :title, :is_wishlist, :artist_id, :collection_id],
           sortable: [:id, :title, :year, :is_wishlist, :inserted_at],
           join_fields: [tag_ids: [binding: :tags, field: :id]],
           default_limit: 20,
           max_limit: 100}

  @primary_key {:id, :binary_id, autogenerate: true}
  @foreign_key_type :binary_id
  schema "albums" do
    field :title, :string
    field :year, :integer
    field :notes, :string
    field :is_wishlist, :boolean, default: false
    field :tag_ids, {:array, :binary_id}, virtual: true

    belongs_to :artist, LittleRedRecord.Collections.Artist
    belongs_to :collection, LittleRedRecord.Collections.Collection
    many_to_many :tags, LittleRedRecord.Collections.Tag, join_through: "album_tags"

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(album, attrs) do
    album
    |> cast(attrs, [:title, :year, :notes, :is_wishlist, :artist_id, :tag_ids, :collection_id])
    |> validate_required([:title, :year, :notes, :is_wishlist, :artist_id, :collection_id])
    |> put_tags_assoc(attrs)
  end

  defp put_tags_assoc(changeset, %{"tag_ids" => tag_ids}) when is_list(tag_ids) do
    tags =
      tag_ids
      |> Enum.uniq()
      |> Enum.map(&LittleRedRecord.Repo.get(LittleRedRecord.Collections.Tag, &1))
      |> Enum.reject(&is_nil/1)

    put_assoc(changeset, :tags, tags)
  end
  defp put_tags_assoc(changeset, %{:tag_ids => tag_ids}) when is_list(tag_ids) do
    tags =
      tag_ids
      |> Enum.uniq()
      |> Enum.map(&LittleRedRecord.Repo.get(LittleRedRecord.Collections.Tag, &1))
      |> Enum.reject(&is_nil/1)

    put_assoc(changeset, :tags, tags)
  end
  defp put_tags_assoc(changeset, _), do: changeset
end
