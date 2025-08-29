defmodule LittleRedRecord.Collections.Collection do
  use Ecto.Schema
  import Ecto.Changeset

  @primary_key {:id, :binary_id, autogenerate: true}
  @foreign_key_type :binary_id
  schema "collections" do
    field :name, :string
    field :public, :boolean, default: false
    field :share_token, :string

    has_many :ownerships, LittleRedRecord.Collections.Ownership
    has_many :users, through: [:ownerships, :user]

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(collection, attrs) do
    collection
    |> cast(attrs, [:name, :public, :share_token])
    |> validate_required([:name, :public, :share_token])
  end
end
