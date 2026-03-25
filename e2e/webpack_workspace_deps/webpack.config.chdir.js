const path = require('path');
module.exports = {
    mode: 'development',
    entry: './src/index.js',
    output: {
        path: path.resolve('dist_chdir'),
        filename: 'bundle.js',
    },
    target: 'node',
};
