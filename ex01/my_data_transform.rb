##
##
## QWASAR.IO -- my_data_transform
##
##
## @param {String} param_1
##
## @return {string[]}
##


def my_data_transform(param_1)
    rows = param_1.split("\n")
    header = rows.shift
    
    transformedRows = rows.map do |row|
    columns = row.split(",")

    email = columns[4]
    emailDomain = email.split("@")[1]

    age = columns[5].to_i
    ageGroup = case age
            when 1..20 then "1->20"
            when 21..40 then "21->40"
            when 41..65 then "41->65"
            when 66..99 then "66->99"
            end

    require 'date'
    orderAt = DateTime.parse(columns[9])
    timeOfDay = case orderAt.hour
            when 6..11 then "morning"
            when 12..17 then "afternoon"
            when 18..23 then "evening"
            end
            
    columns[4] = emailDomain
    columns[5] = ageGroup
    columns[9] = timeOfDay

    columns.join(",")
end

return [header] + transformedRows
end