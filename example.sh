# compiling 

# mkdir build bin 
cd build 
cmake ..
make -j
cd ..

# # Download the dataset
# wget -P ./data/gist ftp://ftp.irisa.fr/local/texmex/corpus/gist.tar.gz
# tar -xzvf ./data/gist/gist.tar.gz -C ./data/gist

# # indexing and querying for symqg
# ./bin/symqg_indexing ./data/gist/gist_base.fvecs 32 400 ./data/gist/symqg_32.index

# ./bin/symqg_querying ./data/gist/symqg_32.index ./data/gist/gist_query.fvecs ./data/gist/gist_groundtruth.ivecs

# # indexing and querying for RabitQ+ with ivf, please refer to python/ivf.py for more information about clustering
# python ./python/ivf.py ./data/gist/gist_base.fvecs 4096 ./data/gist/gist_centroids_4096.fvecs ./data/gist/gist_clusterids_4096.ivecs

# ./bin/ivf_rabitq_indexing ./data/gist/gist_base.fvecs ./data/gist/gist_centroids_4096.fvecs ./data/gist/gist_clusterids_4096.ivecs 3 ./data/gist/ivf_4096_3.index

# ./bin/ivf_rabitq_querying ./data/gist/ivf_4096_3.index ./data/gist/gist_query.fvecs ./data/gist/gist_groundtruth.ivecs

# indexing and querying for RabitQ+ with hnsw, do clustering first
python3 ./python/ivf.py /data/sift/data.fvecs 32 /data/sift/sift_centroids_32.fvecs /data/sift/sift_clusterids_32.ivecs

./bin/hnsw_rabitq_indexing /data/sift/data.fvecs /data/sift/sift_centroids_32.fvecs /data/sift/sift_clusterids_32.ivecs 32 200 5 /data/sift/hnsw_5.index l2 true

./bin/hnsw_rabitq_querying /data/sift/hnsw_5.index /data/sift/query.fvecs /data/sift/true.ivecs
