const _ = require('lodash');
module.exports = {
    version: () => _.VERSION,
    greeting: (name) => _.join(['Hello from lib-b,', name], ' '),
};
