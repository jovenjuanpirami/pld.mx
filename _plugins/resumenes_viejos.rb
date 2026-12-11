# Resúmenes semanales con más de 90 días: noindex, follow y fuera del sitemap.
# Dejan de competir en Google con las guías (casi no tienen impresiones), pero sus ligas se siguen.
# Corre antes que jekyll-sitemap (prioridad :lowest), así que el sitemap ya no los incluye.
module PLDMX
  class ResumenesViejos < Jekyll::Generator
    safe true
    priority :highest
    DIAS = 90

    def generate(site)
      limite = site.time - (DIAS * 86_400)
      n = 0
      site.posts.docs.each do |post|
        next unless post.basename.include?("resumen-semanal")
        next unless post.date < limite
        post.data["sitemap"] = false
        post.data["robots"] ||= "noindex, follow"
        n += 1
      end
      Jekyll.logger.info "Resúmenes viejos:", "#{n} con noindex, follow y fuera del sitemap"
    end
  end
end
