Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760869;
	b=jsUL25Dsz7dKtsgwU1z/3Gi9ofnpm9Ox8oNaGfoBRjgIJUL5auukEaCBVIy/k70Ge7BG
	 c/2wNVPbOo+zKoSjvbaLk7UwEDC1B8U9FFO5jh7q7NADbsVNX4j+hlLDjyDXRWTPq7JtZ
	 5YUSG/PimaCCqT3avYLjcqNTFzS0HHxLmTogD1uMp2pTp9u/x7Lx8xtjAxXEAz1vASISw
	 Bhm5Dql9cTpySv5PUQfu/n8OwWjWNiHbsV2HaT5+jmOHNyIBIJeTntsLXSmKAXqYW3UPJ
	 jqPbYxmKIMplB6jzpUSvmdM4zvWAy5tsEmo5wIwOJ0U8qPi6TlcnxjP9FtIGyD0FN5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760869;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-CACHE:X-CID-P-RULE:
	 X-CID-O-INFO:X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:
	 X-UUID:Received:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-MTK;
	bh=Fmo8YYrSjQtK0xs1HT2cUQcZxN81oCO8+uGorldaUEQ=;
	b=N00I6pFeSocEc63xR2lHu6tppQVLGWqJ+IjHirjdSaXinU4vnFgbyKDZ2aihW3X1eO+u
	 1ehblYDZNExNa/htez8O1Fy+/8eDr38PMHqrd0xDolkvXttpX+R/0Zykjk+6uh7bHlLSo
	 AMbtG4OF6RBcTLr2eoeJ/aIqBNcWl1BEh9xwIddZmbVyihZCTCDCtwfuL8xDMCl9Q/qin
	 bJljiG72oks3QhEXGOEzaMtukMa1gkUQ9E6DH/ApF//0f4+OJv7Ae8mZM+0W23ZyIl+/n
	 FIgG95eQlCrZW1XZ5XGwLPZEhEfMV66tgh6ydKv0DC3bpsPnrcRGB8uxme8ACeIE2+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Q8FrTqRo;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D37760A3823;
	Sun, 20 Dec 2026 10:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D37760A3823
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Q8FrTqRo
X-UUID: 41c7fb90fc5c11f1b9cf3d4034dccee2-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=Fmo8YYrSjQtK0xs1HT2cUQcZxN81oCO8+uGorldaUEQ=;
	b=Q8FrTqRoCUK+Lhq/Dyi9nl2dUC+4jYTPYcLsR1J0Mq/KyMq87MSHCA2WB7z6fSCtmBZgLbXU6gSiGExyWYZ7BBX99CtVCQVaEQM1w/zWs/RG9HTocBEXyH/99XMTsjT2MRBXzVjm1Oac0DNnzyx1HKL6SZr9mEsTvvM4xIaqUpU=;
X-CID-CACHE: Type:Local,Time:202612201801+08,HitQuantity:2
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:0dec59b5-bf11-4549-9beb-297d5f5788be,IP:0,U
	RL:0,TC:0,Content:-5,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTI
	ON:release,TS:-30
X-CID-META: VersionHash:d36851b,CLOUDID:58f0aa54-9102-4070-9a67-1b2d072c6e82,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:2,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,
	COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 41c7fb90fc5c11f1b9cf3d4034dccee2-20261220
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by mailgw01.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 36627724; Sun, 20 Dec 2026 18:00:59 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:00:58 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:00:56 +0800
From: Kyrie Wu <kyrie.wu@mediatek.com>
To: Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, Sakari Ailus
	<sakari.ailus@linux.intel.com>, Laurent Pinchart
	<laurent.pinchart@ideasonboard.com>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, Tiffany Lin <tiffany.lin@mediatek.com>, Andrew-CT Chen
	<andrew-ct.chen@mediatek.com>, Yunfei Dong <yunfei.dong@mediatek.com>,
	Minghsiu Tsai <minghsiu.tsai@mediatek.com>, Houlong Wei
	<houlong.wei@mediatek.com>, Nathan Chancellor <nathan@kernel.org>, "Nick
 Desaulniers" <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>, Nicolas Dufresne
	<nicolas.dufresne@collabora.com>, Kyrie Wu <kyrie.wu@mediatek.com>, "Hans
 Verkuil" <hverkuil+cisco@kernel.org>, Sebastian Fricke
	<sebastian.fricke@collabora.com>, Guangshuo Li <lgs201920130244@gmail.com>,
	Michael Bommarito <michael.bommarito@gmail.com>, Haoxiang Li
	<lihaoxiang@isrc.iscas.ac.cn>, Qianfeng Rong <rongqianfeng@vivo.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>, Alexandre Courbot
	<acourbot@chromium.org>, Xiaoyong Lu <xiaoyong.lu@mediatek.com>, George Sun
	<george.sun@mediatek.com>, <linux-remoteproc@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-media@vger.kernel.org>,
	<llvm@lists.linux.dev>
Subject: [PATCH 15/34] media: mediatek: vcodec: unwind partial H264 and HEVC MV reallocations
Date: Sun, 20 Dec 2026 18:00:09 +0800
Message-ID: <20261220100028.2627682-16-kyrie.wu@mediatek.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
References: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N

Free the complete motion-vector array after any H.264 or HEVC allocation
failure, including untouched old allocations. Clear failed allocation sizes
and the reallocation flag while leaving the resolution change pending.

Recognize an empty array on the next LAT or single-core attempt and rebuild
it before decoding. This prevents mixed old and new buffers from being used
after a partial allocation failure.

Fixes: 59fba9eed5a7 ("media: mediatek: vcodec: support stateless H.264 decoding for mt8192")
Fixes: 2674486aac7d ("media: mediatek: vcodec: support stateless hevc decoder")
Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../decoder/vdec/vdec_h264_req_multi_if.c     | 20 ++++++++++++++-----
 .../decoder/vdec/vdec_hevc_req_multi_if.c     | 14 +++++++++++--
 2 files changed, 27 insertions(+), 7 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_multi_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_multi_if.c
index 1405b1e84d8c..f890b81cf9e9 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_multi_if.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_multi_if.c
@@ -430,11 +430,21 @@ static int vdec_h264_slice_alloc_mv_buf(struct vdec_h264_slice_inst *inst,
 		err = mtk_vcodec_mem_alloc(inst->ctx, mem);
 		if (err) {
 			mtk_vdec_err(inst->ctx, "failed to allocate mv buf");
-			return err;
+			goto err_free_mv_buf;
 		}
 	}
 
 	return 0;
+
+err_free_mv_buf:
+	for (i = 0; i < H264_MAX_MV_NUM; i++) {
+		mem = &inst->mv_buf[i];
+		if (mem->va)
+			mtk_vcodec_mem_free(inst->ctx, mem);
+		mem->size = 0;
+	}
+	inst->realloc_mv_buf = false;
+	return err;
 }
 
 static void vdec_h264_slice_free_mv_buf(struct vdec_h264_slice_inst *inst)
@@ -802,7 +812,7 @@ static int vdec_h264_slice_lat_decode_ext(void *h_vdec, struct mtk_vcodec_mem *b
 	*res_chg = inst->resolution_changed;
 	if (inst->resolution_changed) {
 		mtk_vdec_debug(inst->ctx, "- resolution changed -");
-		if (inst->realloc_mv_buf) {
+		if (inst->realloc_mv_buf || !inst->mv_buf[0].va) {
 			err = vdec_h264_slice_alloc_mv_buf(inst, &inst->ctx->picinfo);
 			inst->realloc_mv_buf = false;
 			if (err)
@@ -938,7 +948,7 @@ static int vdec_h264_slice_lat_decode(void *h_vdec, struct mtk_vcodec_mem *bs,
 	*res_chg = inst->resolution_changed;
 	if (inst->resolution_changed) {
 		mtk_vdec_debug(inst->ctx, "- resolution changed -");
-		if (inst->realloc_mv_buf) {
+		if (inst->realloc_mv_buf || !inst->mv_buf[0].va) {
 			err = vdec_h264_slice_alloc_mv_buf(inst, &inst->ctx->picinfo);
 			inst->realloc_mv_buf = false;
 			if (err)
@@ -1072,7 +1082,7 @@ static int vdec_h264_slice_single_decode_ext(void *h_vdec, struct mtk_vcodec_mem
 	*res_chg = inst->resolution_changed;
 	if (inst->resolution_changed) {
 		mtk_vdec_debug(inst->ctx, "- resolution changed -");
-		if (inst->realloc_mv_buf) {
+		if (inst->realloc_mv_buf || !inst->mv_buf[0].va) {
 			err = vdec_h264_slice_alloc_mv_buf(inst, &inst->ctx->picinfo);
 			inst->realloc_mv_buf = false;
 			if (err)
@@ -1176,7 +1186,7 @@ static int vdec_h264_slice_single_decode(void *h_vdec, struct mtk_vcodec_mem *bs
 	*res_chg = inst->resolution_changed;
 	if (inst->resolution_changed) {
 		mtk_vdec_debug(inst->ctx, "- resolution changed -");
-		if (inst->realloc_mv_buf) {
+		if (inst->realloc_mv_buf || !inst->mv_buf[0].va) {
 			err = vdec_h264_slice_alloc_mv_buf(inst, &inst->ctx->picinfo);
 			inst->realloc_mv_buf = false;
 			if (err)
diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_hevc_req_multi_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_hevc_req_multi_if.c
index 522f1532e819..e7d796debb17 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_hevc_req_multi_if.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_hevc_req_multi_if.c
@@ -664,11 +664,21 @@ static int vdec_hevc_slice_alloc_mv_buf(struct vdec_hevc_slice_inst *inst,
 		err = mtk_vcodec_mem_alloc(inst->ctx, mem);
 		if (err) {
 			mtk_vdec_err(inst->ctx, "failed to allocate mv buf");
-			return err;
+			goto err_free_mv_buf;
 		}
 	}
 
 	return 0;
+
+err_free_mv_buf:
+	for (i = 0; i < HEVC_MAX_MV_NUM; i++) {
+		mem = &inst->mv_buf[i];
+		if (mem->va)
+			mtk_vcodec_mem_free(inst->ctx, mem);
+		mem->size = 0;
+	}
+	inst->realloc_mv_buf = false;
+	return err;
 }
 
 static void vdec_hevc_slice_free_mv_buf(struct vdec_hevc_slice_inst *inst)
@@ -755,7 +765,7 @@ static int vdec_hevc_slice_setup_lat_buffer(struct vdec_hevc_slice_inst *inst,
 	*res_chg = inst->resolution_changed;
 	if (inst->resolution_changed) {
 		mtk_vdec_debug(inst->ctx, "- resolution changed -");
-		if (inst->realloc_mv_buf) {
+		if (inst->realloc_mv_buf || !inst->mv_buf[0].va) {
 			err = vdec_hevc_slice_alloc_mv_buf(inst, &inst->ctx->picinfo);
 			inst->realloc_mv_buf = false;
 			if (err)
