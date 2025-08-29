defmodule LittleRedRecord.Repo.Migrations.CreateCollectionOwnerships do
  use Ecto.Migration

  def change do
    create table(:collection_ownerships, primary_key: false) do
      add :id, :binary_id, primary_key: true
      add :role, :string
      add :user_id, references(:users, on_delete: :nothing, type: :binary_id)
      add :collection_id, references(:collections, on_delete: :nothing, type: :binary_id)

      timestamps(type: :utc_datetime)
    end

    create index(:collection_ownerships, [:user_id])
    create index(:collection_ownerships, [:collection_id])
  end
end
