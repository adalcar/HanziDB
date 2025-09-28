-- WARNING: This schema is for context only and is not meant to be run.
-- Table order and constraints may not be valid for execution.

CREATE TABLE public.Characters (
  id bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  Character text NOT NULL UNIQUE,
  Radical_form text UNIQUE,
  Meaning text NOT NULL,
  Unicode text,
  Pinyin text,
  CONSTRAINT Characters_pkey PRIMARY KEY (id)
);
CREATE TABLE public.Sentences (
  id bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  Sentence text NOT NULL UNIQUE,
  Meaning text NOT NULL,
  CONSTRAINT Sentences_pkey PRIMARY KEY (id)
);
CREATE TABLE public.Words (
  id bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  Word text NOT NULL UNIQUE,
  Meanings text NOT NULL,
  Example_sentences json,
  Grammar_Rules text,
  CONSTRAINT Words_pkey PRIMARY KEY (id)
);
CREATE TABLE public.Sentence_structure (
  Source_sentence text NOT NULL,
  Position smallint NOT NULL,
  Word text,
  CONSTRAINT Sentence_structure_pkey PRIMARY KEY (Source_sentence, Position),
  CONSTRAINT Sentence_structure_Word_fkey FOREIGN KEY (Word) REFERENCES public.Characters(Character),
  CONSTRAINT Sentence_structure_Source_sentence_fkey FOREIGN KEY (Source_sentence) REFERENCES public.Sentences(Sentence)
);
CREATE TABLE public.Source_Radicals (
  Base_character text NOT NULL DEFAULT ''::text,
  Component text NOT NULL,
  CONSTRAINT Source_Radicals_pkey PRIMARY KEY (Base_character, Component),
  CONSTRAINT Source Radicals_Base character_fkey FOREIGN KEY (Base_character) REFERENCES public.Characters(Character),
  CONSTRAINT Source Radicals_Component_fkey FOREIGN KEY (Component) REFERENCES public.Characters(Radical_form)
);
CREATE TABLE public.Word_structure (
  Word text NOT NULL,
  Position smallint NOT NULL,
  Character text,
  CONSTRAINT Word_structure_pkey PRIMARY KEY (Word, Position),
  CONSTRAINT Word structure_Word_fkey FOREIGN KEY (Word) REFERENCES public.Words(Word),
  CONSTRAINT Word structure_Character_fkey FOREIGN KEY (Character) REFERENCES public.Characters(Character)
);