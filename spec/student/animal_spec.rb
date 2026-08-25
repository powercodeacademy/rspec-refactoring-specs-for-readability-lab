# frozen_string_literal: true

describe Animal do
  describe "a dog" do
    let(:animal) { Animal.new("Dog", 3, "Dog") }

    it "returns the correct name" do
      expect(animal.name).to eq("Dog")
    end

    it "returns the correct age" do
      expect(animal.age).to eq(3)
    end

    it "speaks correctly" do
      expect(animal.speak).to eq("Woof!")
    end
  end

  describe "a cat" do
    let(:animal) { Animal.new("Cat", 2, "Cat") }

    it "returns the correct name" do
      expect(animal.name).to eq("Cat")
    end

    it "returns the correct age" do
      expect(animal.age).to eq(2)
    end

    it "speaks correctly" do
      expect(animal.speak).to eq("Meow!")
    end
  end

  describe "a cow" do
    let(:animal) { Animal.new("Bessie", 5, "Cow") }

    it "speaks correctly" do
      expect(animal.speak).to eq("Moo!")
    end
  end

  describe "an animal with an unknown species" do
    let(:animal) { Animal.new("Mystery", 1) }

    it "speaks with a default sound" do
      expect(animal.speak).to eq("...")
    end
  end 
end