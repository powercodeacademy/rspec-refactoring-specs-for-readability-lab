describe Animal do
  let(:dog) { Animal.new("Dog", 3, "Dog") }
  let(:cat) { Animal.new("Cat", 2, "Cat") }
  let(:cow) { Animal.new("Bessie", 5, "Cow") }
  let(:unknown_animal) { Animal.new("Mystery", 1) }

  context "when it is a dog" do
    let(:animal) { dog }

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

  context "when it is a cat" do
    let(:animal) { cat }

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

  context "when it is a cow" do
    let(:animal) { cow }

    it "returns the correct name" do
      expect(animal.name).to eq("Bessie")
    end

    it "returns the correct age" do
      expect(animal.age).to eq(5)
    end

    it "speaks correctly" do
      expect(animal.speak).to eq("Moo!")
    end
  end

  context "when it is an unknown species" do
    let(:animal) { unknown_animal }

    it "returns the original name" do
      expect(animal.name).to eq("Mystery")
    end

    it "returns the original age" do
      expect(animal.age).to eq(1)
    end

    it "speaks with an ellipsis" do
      expect(animal.speak).to eq("...")
    end
  end
end