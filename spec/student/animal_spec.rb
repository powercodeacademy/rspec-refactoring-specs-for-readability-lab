# frozen_string_literal: true

describe Animal do
  let(:dog) { described_class.new("Dog", 3, "Dog") }
  let(:cat) { described_class.new("Cat", 2, "Cat") }
  let(:cow) { described_class.new("Bessie", 5, "Cow") }
  let(:unknown) { described_class.new("Mystery", 1) }

  it "returns the correct name for a dog" do
    expect(dog.name).to eq("Dog")
  end

  it "returns the correct age for a dog" do
    expect(dog.age).to eq(3)
  end

  it "speaks correctly for a dog" do
    expect(dog.speak).to eq("Woof!")
  end

  it "returns the correct name for a cat" do
    expect(cat.name).to eq("Cat")
  end

  it "returns the correct age for a cat" do
    expect(cat.age).to eq(2)
  end

  it "speaks correctly for a cat" do
    expect(cat.speak).to eq("Meow!")
  end

  it "speaks correctly for a cow" do
    expect(cow.speak).to eq("Moo!")
  end

  it "speaks correctly for an unknown species" do
    expect(unknown.speak).to eq("...")
  end
end
