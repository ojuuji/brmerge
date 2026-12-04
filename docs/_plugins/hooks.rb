# frozen_string_literal: true

Jekyll::Hooks.register :site, :post_write do
  system("cd .. && npm run install") || abort("app build failed")
end
