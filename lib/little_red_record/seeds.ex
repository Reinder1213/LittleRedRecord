defmodule LittleRedRecord.Seeds do
  @moduledoc """
  Little helpers for local development.
  """

  alias LittleRedRecord.Repo
  alias LittleRedRecord.Accounts.User
  alias LittleRedRecord.Collections.Collection
  alias LittleRedRecord.Collections.Tag
  alias LittleRedRecord.Collections.Album
  alias LittleRedRecord.Collections.Artist
  alias LittleRedRecord.Collections.Ownership

  @tags ~w(rock metal punk jazz blues folk indie techno)

  def seed_user_w_collection() do
    user = seed_user()

    collection = Repo.insert!(%Collection{
      name: Faker.Person.name() <> "'s Collection"
    })

    Repo.insert!(%Ownership{
      user_id: user.id,
      collection_id: collection.id,
      role: "admin"
    })

    tags = [Repo.insert!(%Tag{name: Enum.random(@tags), collection_id: collection.id}),
    Repo.insert!(%Tag{name: Enum.random(@tags), collection_id: collection.id})]

    for t <- tags do
      artist = Repo.insert!(%Artist{name: Faker.Person.name(), collection_id: collection.id})
      Repo.insert!(%Album{title: Faker.Lorem.word(), artist_id: artist.id, collection_id: collection.id, tag_ids: [t.id]})
    end
  end

  @spec seed_user() :: User.t()
  def seed_user() do
    Repo.insert!(%User{email: Faker.Internet.email(), hashed_password: "password"})
  end
end
