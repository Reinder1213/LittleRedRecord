defmodule LittleRedRecord.Factory do
  use ExMachina.Ecto, repo: LittleRedRecord.Repo

  def user_factory do
    %LittleRedRecord.Accounts.User{
      email: sequence(:email, &"user#{&1}@example.com"),
      hashed_password: Bcrypt.hash_pwd_salt("password123")
    }
  end

  def collection_factory do
    %LittleRedRecord.Collections.Collection{
      name: Faker.Music.album(),
      public: false,
      share_token: Faker.String.base64(32)
    }
  end

  def ownership_factory do
    %LittleRedRecord.Collections.Ownership{
      role: Enum.random(["admin", "member"]),
      user: build(:user),
      collection: build(:collection)
    }
  end

  def artist_factory do
    %LittleRedRecord.Collections.Artist{
      name: Faker.Person.name(),
      collection: build(:collection)
    }
  end

  def tag_factory do
    %LittleRedRecord.Collections.Tag{
      name: Faker.Music.genre(),
      collection: build(:collection)
    }
  end

  def album_factory do
    %LittleRedRecord.Collections.Album{
      title: Faker.Music.album(),
      year: Enum.random(1950..2024),
      notes: Faker.Lorem.sentence(),
      is_wishlist: false,
      artist: build(:artist),
      collection: build(:collection)
    }
  end

  # Convenience functions for building with associations
  def user_with_collections_factory do
    user = build(:user)

    %{user |
      ownerships: build_list(2, :ownership, user: user),
      collections: build_list(2, :collection)
    }
  end

  def collection_with_users_factory do
    collection = build(:collection)

    %{collection |
      ownerships: build_list(3, :ownership, collection: collection),
      users: build_list(3, :user)
    }
  end

  def album_with_tags_factory do
    album = build(:album)
    tags = build_list(3, :tag, collection: album.collection)

    %{album | tags: tags}
  end

  def artist_with_albums_factory do
    artist = build(:artist)
    albums = build_list(3, :album, artist: artist, collection: artist.collection)

    %{artist | albums: albums}
  end
end
