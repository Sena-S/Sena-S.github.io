# Creates Japanese-UI copies of every talk and blog post under /ja/.
# The body text is the same; only the page chrome (menu, labels, dates)
# switches to Japanese because the copy carries `locale: ja`.
module Jekyll
  class JaMirrorGenerator < Generator
    safe true
    priority :lowest

    def generate(site)
      docs = []
      docs.concat(site.collections["talks"].docs) if site.collections["talks"]
      docs.concat(site.posts.docs)

      docs.each do |doc|
        next if doc.data["published"] == false

        url = "/ja#{doc.url}"
        dir = File.dirname(url.end_with?("/") ? "#{url}index.html" : url)
        name = File.basename(doc.path)

        page = PageWithoutAFile.new(site, site.source, dir, name)
        page.content = doc.content.dup
        page.data.merge!(doc.data.reject { |k, _| %w[permalink excerpt].include?(k) })
        page.data["permalink"] = url
        page.data["locale"] = "ja"
        page.data["layout"] ||= (doc.collection.label == "talks" ? "talk" : "single")
        page.data["sitemap"] = true
        site.pages << page
      end
    end
  end
end
