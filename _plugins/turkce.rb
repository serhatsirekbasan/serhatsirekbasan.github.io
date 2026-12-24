# al-folio temasındaki sabit İngilizce arayüz yazılarını derleme sonunda Türkçeleştirir.
# Tema dosyaları kopyalanmadığı için tema güncellemeleri olduğu gibi alınabilir.
module Turkce
  SAYFA = {
    '>news</a>' => '>duyurular</a>',
    '>latest posts</a>' => '>son yazılar</a>',
    '>selected publications</a>' => '>seçili yayınlar</a>',
    'No news so far...' => 'Henüz duyuru yok.',
    'placeholder="Type to filter"' => 'placeholder="Süzmek için yazın" aria-label="Süzmek için yazın"',
    '>Toggle navigation<' => '>Menüyü aç veya kapat<',
    'aria-label="Toggle navigation"' => 'aria-label="Menüyü aç veya kapat"',
    'title="Search" aria-label="Open search"' => 'title="Ara" aria-label="Aramayı aç"',
    'title="Change theme" aria-label="Change color theme"' => 'title="Tema" aria-label="Renk temasını değiştir"',
    '(current)' => '(bu sayfa)',
    '&copy; Copyright' => '&copy;',
    '© Copyright' => '©',
    'role="button">Abs</a>' => 'role="button">Özet</a>',
    '>Contact Information<' => '>Kişisel bilgiler<',
    '>Professional Summary<' => '>Çalışma alanları<',
    '<b>Name</b>' => '<b>Ad</b>',
    '<b>Professional Title</b>' => '<b>Unvan</b>',
    '<b>Email</b>' => '<b>E-posta</b>',
    '<b>Phone</b>' => '<b>Telefon</b>',
    '<b>Location</b>' => '<b>Kurum</b>',
    '<b>Website</b>' => '<b>Web sitesi</b>',
    '>Experience<' => '>Görevler<',
    '>Education<' => '>Eğitim<',
    '>Awards<' => '>Ödüller<',
    '>Languages<' => '>Diller<',
    '>Skills<' => '>Beceriler<',
    '>Certificates<' => '>Sertifikalar<'
  }.freeze
  BETIK = {
    'Change theme to light' => 'Açık temaya geç', 'Change the theme of the site to Light' => '',
    'Change theme to dark' => 'Koyu temaya geç', 'Change the theme of the site to Dark' => '',
    'Use system default theme' => 'Sistem temasını kullan', 'Change the theme of the site to System Default' => '',
    'Type to start searching' => 'Aramak için yazın'
  }.freeze

  def self.cevir(sayfa)
    return unless sayfa.output.is_a?(String)

    if sayfa.output_ext == '.html'
      SAYFA.each { |en, tr| sayfa.output = sayfa.output.gsub(en, tr) }
      # Yazar listesindeki son bağlaç: "A, B, and C" -> "A, B ve C"
      sayfa.output = sayfa.output.gsub(%r{<div class="author">.*?</div>}m) { |y| y.gsub(/,?\s+and\s+/, ' ve ') }
      # additional_info alanından sonra kalan boşluk: "60(2) , 2026"
      sayfa.output = sayfa.output.gsub(%r{(<div class="periodical">.*?)\s+,\s+(\d{4})}m, '\1, \2')
    elsif sayfa.output_ext == '.js'
      BETIK.each { |en, tr| sayfa.output = sayfa.output.gsub(en, tr) }
    end
  end
end

Jekyll::Hooks.register(%i[pages documents], :post_render) { |sayfa| Turkce.cevir(sayfa) }
