##
##
## QWASAR.IO -- my_data_process
##
##
## @param {String[]} param_1
##
## @return {string}
##


def my_data_process(param_1)
    header = param_1[0].split(",")

    relevant_columns = ["Gender", "Email", "Age", "City", "Device", "Order At"]

    relevant_index = header.each_with_index.select { |col, idx| relevant_columns.include?(col) }.map { |col, idx| idx }

    data_hash = {}
    relevant_columns.each do |column|
        data_hash[column] = {}
    end

    param_1[1..-1].each do |row|
        columns = row.split(",")

        relevant_index.each_with_index do |col_idx, rel_col_idx|
            value = columns[col_idx]
            column_name = relevant_columns[rel_col_idx]

            if data_hash[column_name].key?(value)
                data_hash[column_name][value] += 1
            else
                data_hash[column_name][value] = 1
            end
        end
    end
    return data_hash.to_json
end