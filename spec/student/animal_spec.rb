# frozen_string_literal: true

describe Animal do

  let(:name) { "Dog" }
  let(:age) { 3 }
  let(:species) { "Dog" }
  let(:animal) { Animal.new(name, age, species) }

  def make_animal_speak(animal)
    animal.speak
  end

  before do
    @sound = make_animal_speak(animal)
  end
  
  context "when species is Dog" do
  it "returns the correct name multiple times" do
    expect(animal.name).to eq(name)
    expect(animal.name).to eq(name)
  end

  it "returns the correct age multiple times" do
    expect(animal.age).to eq(age)
    expect(animal.age).to eq(age)
  end

  it "returns the correct animal sound multiple times" do
    expect(@sound).to eq("Woof!")
    expect(@sound).to eq("Woof!")
  end
end

context "when species is Cat" do
  let(:name) { "Cat" }
  let(:age) { 2 }
  let(:species) { "Cat" }

  it "returns the correct name for a cat multiple times" do
    expect(animal.name).to eq(name)
    expect(animal.name).to eq(name)
  end

  it "returns the correct age for a cat multiple times" do
    expect(animal.age).to eq(age)
    expect(animal.age).to eq(age)
  end

   it "returns the correct animal sound multiple times" do
    expect(@sound).to eq("Meow!")
    expect(@sound).to eq("Meow!")
  end
end

context "when species is Cow" do
  let(:species) { "Cow" }

   it "returns the correct animal sound multiple times" do
    expect(@sound).to eq("Moo!")
    expect(@sound).to eq("Moo!")
  end
end

context "when species is unkown" do
  let(:species) {"Mystery"}
  let(:age) { 1 }

it "speaks with fallback multiple times" do
      expect(animal.speak).to eq("...")
      expect(animal.speak).to eq("...")
    end
  end
end