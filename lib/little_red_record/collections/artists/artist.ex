defmodule LittleRedRecord.Collections.Artist do
  use Ecto.Schema
  import Ecto.Changeset

  @derive {Flop.Schema,
           filterable: [:id, :name, :collection_id],
           sortable: [:id, :name, :inserted_at],
           default_limit: 20,
           max_limit: 100}

  @primary_key {:id, :binary_id, autogenerate: true}
  @foreign_key_type :binary_id
  schema "artists" do
    field :name, :string

    has_many :albums, LittleRedRecord.Collections.Album
    belongs_to :collection, LittleRedRecord.Collections.Collection

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(artist, attrs) do
    artist
    |> cast(attrs, [:name, :collection_id])
    |> validate_required([:name, :collection_id])
    |> unique_constraint([:name, :collection_id], name: :artists_name_collection_id_index)
  end
end
