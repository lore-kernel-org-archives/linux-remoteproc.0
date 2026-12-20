Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760865;
	b=l77Qq/eNtt2G/NkwHp737/M8cXggRmhvxSodZjD5m7P+m5zX6a5yxuIUSM7bweV3i1Gk
	 EH+fs+dhj6GL8bI9mJ7Lo/jAi5Uxlo6LY78iUyuQuuHWhbfXFQCDIfa/kQNIGj77RyGhD
	 56VFNEoVxdx2Atg0Dd9Odxsz9ggHwyutSXaEq5a9nRYqm1z2N8qJCNgB/VgSJTa07L1C3
	 4FeRV6Rb95rKI9tp+00O/7aDhOe2a8FEFg3BLXUtG4z5WdgPHeJPRyayKWUWyismAoq2R
	 xn+KJxYn+/k+ROFZ46N/rJ1OWRJnxHT3jbgkbMYq8EbpeAJvbnnr1N62T31Ez3e9hEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760865;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=aletETT5/3Axv9Slu3QeQORyOCOUOa6murvVGa3/Qb0=;
	b=rfxSxMSuWVm4341h4fwhJE4fxIiycbm59IU22TMBVE76nwX8wa9LoRZa2tZfpmuS5mu0
	 d8dklcMwSKn8ZmjgWSo007PjtjjS4yibemKIKVLUDHfHJm1XVCqiA96OFu5Ph/GnC+4qa
	 Rp1JcdHGnLSiF6FcqvlPp66cRutHlXSWSIK7n1+wAIO9Bg2zERbcp2ZTIQgicVQe4FiEm
	 xR4atrnMpB868zKC+RIeOxhBVpb2ij3jzF4MWm3/ky6HSqhVhWVtNe8AWX3wXvPZbcOIo
	 9elEHs0Kqo8f+i4ixbnmufy9M6Jmdv6WhePIUJC/EivsqF0VA0i1lhhF0gf1R4MwS5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=F7j8W3Ya;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C49DD60A3812;
	Sun, 20 Dec 2026 10:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C49DD60A3812
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=F7j8W3Ya
X-UUID: 42c45aa2fc5c11f1a7aecdb2598be72c-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=aletETT5/3Axv9Slu3QeQORyOCOUOa6murvVGa3/Qb0=;
	b=F7j8W3YaGDLrPWnzgw81Is2SVYz7jc4bR8dqO90rCfnAMQOpnoVZevulOjcxzeb6TcLQrAWGncKGp1HzUbng5bTlZOMoNojGwPNlsGHv5ETv+WxtFpqjHBPQ6qFAPKsxCWno7UbBODBHE4nKKIJ0ZMfzR11PfZqOajNvzzB3U0Q=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:f401a81d-6077-433a-9c78-7a05794c3d91,IP:0,U
	RL:0,TC:0,Content:-25,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACT
	ION:release,TS:-50
X-CID-META: VersionHash:d36851b,CLOUDID:f1162b22-bdbe-4947-90a2-b6d10ffcbddc,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|160|836|865|888|898,TC:-5,Conten
	t:0|15|50|99,EDM:2|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil
	,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 42c45aa2fc5c11f1a7aecdb2598be72c-20261220
Received: from mtkmbs14n2.mediatek.inc [(172.21.101.76)] by mailgw02.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1785473875; Sun, 20 Dec 2026 18:01:01 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:00:59 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:00:58 +0800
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
Subject: [PATCH 16/34] media: mediatek: vcodec: unwind single-core H264 MV allocation failures
Date: Sun, 20 Dec 2026 18:00:10 +0800
Message-ID: <20261220100028.2627682-17-kyrie.wu@mediatek.com>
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

Unwind the complete single-core H.264 motion-vector array after allocation
failure. Clear every published DMA slot, including untouched old
allocations, and reset failed sizes and the reallocation flag.

Leave the resolution change pending and recognize an empty array on retry
so decoding cannot resume with a partially rebuilt array.

Fixes: 06fa5f757dc5 ("media: mtk-vcodec: vdec: support stateless H.264 decoding")
Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../vcodec/decoder/vdec/vdec_h264_req_if.c        | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_if.c
index 0e69228a3e7f..c1e8780bad21 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_if.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_if.c
@@ -200,12 +200,23 @@ static int alloc_mv_buf(struct vdec_h264_slice_inst *inst,
 		err = mtk_vcodec_mem_alloc(inst->ctx, mem);
 		if (err) {
 			mtk_vdec_err(inst->ctx, "failed to allocate mv buf");
-			return err;
+			goto err_free_mv_buf;
 		}
 		inst->vsi_ctx.mv_buf_dma[i] = mem->dma_addr;
 	}
 
 	return 0;
+
+err_free_mv_buf:
+	for (i = 0; i < H264_MAX_MV_NUM; i++) {
+		inst->vsi_ctx.mv_buf_dma[i] = 0;
+		mem = &inst->mv_buf[i];
+		if (mem->va)
+			mtk_vcodec_mem_free(inst->ctx, mem);
+		mem->size = 0;
+	}
+	inst->vsi_ctx.dec.realloc_mv_buf = false;
+	return err;
 }
 
 static void free_mv_buf(struct vdec_h264_slice_inst *inst)
@@ -390,7 +401,7 @@ static int vdec_h264_slice_decode(void *h_vdec, struct mtk_vcodec_mem *bs,
 	*res_chg = inst->vsi_ctx.dec.resolution_changed;
 	if (*res_chg) {
 		mtk_vdec_debug(inst->ctx, "- resolution changed -");
-		if (inst->vsi_ctx.dec.realloc_mv_buf) {
+		if (inst->vsi_ctx.dec.realloc_mv_buf || !inst->mv_buf[0].va) {
 			err = alloc_mv_buf(inst, &inst->ctx->picinfo);
 			inst->vsi_ctx.dec.realloc_mv_buf = false;
 			if (err)
