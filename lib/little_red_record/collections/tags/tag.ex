defmodule LittleRedRecord.Collections.Tag do
  use Ecto.Schema
  import Ecto.Changeset

  @derive {Flop.Schema,
           filterable: [:id, :name, :collection_id],
           sortable: [:id, :name, :inserted_at],
           default_limit: 20,
           max_limit: 100}

  @primary_key {:id, :binary_id, autogenerate: true}
  @foreign_key_type :binary_id
  schema "tags" do
    field :name, :string

    many_to_many :albums, LittleRedRecord.Collections.Album, join_through: "album_tags"
    belongs_to :collection, LittleRedRecord.Collections.Collection

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(tag, attrs) do
    tag
    |> cast(attrs, [:name, :collection_id])
    |> validate_required([:name, :collection_id])
  end
end
