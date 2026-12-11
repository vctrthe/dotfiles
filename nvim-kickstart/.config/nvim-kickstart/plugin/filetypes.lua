-- File compose dikenali sebagai yaml.docker-compose:
-- docker_compose_language_service DAN yamlls sama-sama menempel.
vim.filetype.add {
  filename = {
    ['compose.yaml'] = 'yaml.docker-compose',
    ['compose.yml'] = 'yaml.docker-compose',
    ['docker-compose.yaml'] = 'yaml.docker-compose',
    ['docker-compose.yml'] = 'yaml.docker-compose',
  },
  pattern = {
    -- override per environment, misal compose.prod.yaml, docker-compose.dev.yml
    ['.*/compose%..+%.ya?ml'] = 'yaml.docker-compose',
    ['.*/docker%-compose%..+%.ya?ml'] = 'yaml.docker-compose',
  },
}
