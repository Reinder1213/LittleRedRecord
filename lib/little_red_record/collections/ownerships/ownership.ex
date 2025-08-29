defmodule LittleRedRecord.Collections.Ownership do
  use Ecto.Schema
  import Ecto.Changeset

  @primary_key {:id, :binary_id, autogenerate: true}
  @foreign_key_type :binary_id
  schema "collection_ownerships" do
    field :role, :string

    belongs_to :user, LittleRedRecord.Accounts.User
    belongs_to :collection, LittleRedRecord.Collections.Collection

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(ownership, attrs) do
    ownership
    |> cast(attrs, [:role, :user_id, :collection_id])
    |> validate_required([:role, :user_id, :collection_id])
    |> validate_inclusion(:role, ["admin", "member"])
    |> unique_constraint([:user_id, :collection_id], name: :collection_ownerships_user_id_collection_id_index)
  end
end
