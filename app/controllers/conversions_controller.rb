class ConversionsController < ApplicationController
  before_action :require_login

  def index
    @conversions = current_user.conversions.order(created_at: :desc)
  end

  def create
    conversion = current_user.conversions.build(input_file: params[:file])
    conversion.original_filename = params[:file]&.original_filename

    if conversion.save
      EpubConversionService.new(conversion).call
      redirect_to conversions_path, notice: "Arquivo convertido com sucesso."
    else
      redirect_to conversions_path, alert: conversion.errors.full_messages.to_sentence
    end
  rescue EpubConversionService::CalibreNotInstalledError
    redirect_to conversions_path, alert: "Calibre/ebook-convert nao encontrado."
  rescue EpubConversionService::ConversionFailedError
    redirect_to conversions_path, alert: "Nao foi possivel converter o arquivo."
  end

  def download
    conversion = current_user.conversions.find(params[:id])

    unless conversion.converted_file.attached?
      redirect_to conversions_path, alert: "Arquivo convertido nao encontrado."
      return
    end

    send_data conversion.converted_file.download,
              filename: conversion.converted_filename,
              type: EpubConversionService::EPUB_CONTENT_TYPE,
              disposition: "attachment"
  end

  def destroy
    conversion = current_user.conversions.find(params[:id])
    conversion.destroy!

    redirect_to conversions_path, notice: "Conversao apagada com sucesso."
  end
end
