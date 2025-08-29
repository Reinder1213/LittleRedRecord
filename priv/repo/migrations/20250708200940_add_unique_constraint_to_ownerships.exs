defmodule LittleRedRecord.Repo.Migrations.AddUniqueConstraintToOwnerships do
  use Ecto.Migration

  def change do
    create unique_index(:collection_ownerships, [:user_id, :collection_id],
      name: :collection_ownerships_user_id_collection_id_index)
  end
end
