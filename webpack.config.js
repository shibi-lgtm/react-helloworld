const path = require('path');

module.exports = {
  // entry file
  entry: './main.js',

  // output bundle written next to index.html
  output: {
    path: path.resolve(__dirname),
    filename: 'index.js'
  },

  devServer: {
    port: 7777,
    static: { directory: __dirname }
  },

  module: {
    rules: [
      {
        test: /\.jsx?$/,
        exclude: /node_modules/,
        loader: 'babel-loader',
        options: {
          presets: ['@babel/preset-env', '@babel/preset-react']
        }
      }
    ]
  }
};
