Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760889;
	b=wd9NeC8+YUfErdDF6hUKGra2ODMGeexqGRJpd83T29tqlp2WE720vjIjCLApcG7/CTOI
	 ROEmC/fF+nbIgFieD1L31+UPjs1TjV5H/DCrV+R0/z7yS9qlHpV0uM4mzrGCknwKJ4Trv
	 2JP2+hj3AqSvgOtwkj12UmBlZYHuz/OGhdssdADvanQxW9crn29Pz2hyGUxOfqSQPAnxf
	 lczmfBpS32bRqSLodZQ0MVoqnrmYZWNMs1mZHidSuGx8biVFX78MkyqBq/O77+d3bfb69
	 XBxUHZywODEnE1oLaVPqd8DPUzGpR/dW6TEWZI+ZMMVhH+jRaMHPPBMODvdGP2SLGXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760889;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=aNRs1abPKEHy4duqiJtP1S7GO6WaiQXqhKSsULBHBJg=;
	b=1fQHh1PXPww6ax27k2Nv+nKCfP/Fx+h7reBVDHYmUVp/F7/WWYY9HtbM9nvRd/CaUWXd
	 dSVVT/nSirHld5yCcYjCqrrBX0y8C9Ezlk+ZNmqAAuDCM4XPN8kJ+H1V3hS54lg2GaAL7
	 C9s175ju/q/7eWI+GbRXGO1/CABcC+Qee0/nBec1pD/qo7rtDAX66pGH613gi3EghRgH/
	 lDun8Uk2GUMTxWcXRFua/O1MiuJhkM/2XuK9si7Pe2gD42gRBIhR2vuAP7wjBzfMj5PXY
	 xk8fHEXUU8aalDsghDQkr2dJH/b480uXJHaj+p79wbtrJ/VC3agqAPOP04jMvXi9PVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=SGbuJQXQ;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3ADF60A2609;
	Sun, 20 Dec 2026 10:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3ADF60A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=SGbuJQXQ
X-UUID: 505a16acfc5c11f1a7aecdb2598be72c-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=aNRs1abPKEHy4duqiJtP1S7GO6WaiQXqhKSsULBHBJg=;
	b=SGbuJQXQwlulVL8b86/VRFDy37H4lbZmr3MsCRWzQWIFyMlKBcqAX/lRwE9H67ldOAwpp5lWLn+TlnJY/2uHvq0xWvois3RfuLXuB580nkRs9QND72/NH/1+IW4PdFJyNKztW+fnScwEpAT6+y+gSQw6rGmt86LoWtm7TusnEWQ=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:04ed27ec-daf1-4c19-82fe-bfdfac80c51d,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:38f1aa54-9102-4070-9a67-1b2d072c6e82,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 505a16acfc5c11f1a7aecdb2598be72c-20261220
Received: from mtkmbs11n2.mediatek.inc [(172.21.101.187)] by mailgw02.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1277920341; Sun, 20 Dec 2026 18:01:24 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:01:22 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:01:21 +0800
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
Subject: [PATCH 29/34] media: mediatek: vcodec: size debugfs output while holding its lock
Date: Sun, 20 Dec 2026 18:00:23 +0800
Message-ID: <20261220100028.2627682-30-kyrie.wu@mediatek.com>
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

Snapshot the instance count and allocate debugfs output while holding the
mutex used by instance writers and command updates. Otherwise a newly
opened instance can grow the traversal after the buffer was sized.

Hold the mutex through command parsing and traversal, and unlock on both
allocation failure and the shared output path, including help output.

Fixes: 07b7e505ff13 ("media: mediatek: vcodec: Get each context resolution information")
Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../mediatek/vcodec/common/mtk_vcodec_dbgfs.c      | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c
index 77f1f5eecf86..18697a8eeb6c 100644
--- a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c
+++ b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c
@@ -109,13 +109,18 @@ static ssize_t mtk_vdec_dbgfs_read(struct file *filp, char __user *ubuf,
 	struct mtk_vcodec_dbgfs *dbgfs = &vcodec_dev->dbgfs;
 	struct mtk_vcodec_dbgfs_inst *dbgfs_inst;
 	struct mtk_vcodec_dec_ctx *ctx;
-	int total_len = 200 * (dbgfs->inst_count == 0 ? 1 : dbgfs->inst_count);
+	int total_len;
 	int used_len = 0, curr_len, ret;
 	bool dbgfs_index[MTK_VDEC_DBGFS_MAX] = {0};
-	char *buf = kmalloc(total_len, GFP_KERNEL);
+	char *buf;
 
-	if (!buf)
+	mutex_lock(&dbgfs->dbgfs_lock);
+	total_len = 200 * (dbgfs->inst_count == 0 ? 1 : dbgfs->inst_count);
+	buf = kmalloc(total_len, GFP_KERNEL);
+	if (!buf) {
+		mutex_unlock(&dbgfs->dbgfs_lock);
 		return -ENOMEM;
+	}
 
 	if (strstr(dbgfs->dbgfs_buf, "-help") || dbgfs->buf_size == 1) {
 		mtk_vdec_dbgfs_get_help(buf, &used_len, total_len);
@@ -128,7 +133,6 @@ static ssize_t mtk_vdec_dbgfs_read(struct file *filp, char __user *ubuf,
 	if (strstr(dbgfs->dbgfs_buf, "-format"))
 		dbgfs_index[MTK_VDEC_DBGFS_FORMAT] = true;
 
-	mutex_lock(&dbgfs->dbgfs_lock);
 	list_for_each_entry(dbgfs_inst, &dbgfs->dbgfs_head, node) {
 		ctx = dbgfs_inst->vcodec_ctx;
 
@@ -148,8 +152,8 @@ static ssize_t mtk_vdec_dbgfs_read(struct file *filp, char __user *ubuf,
 		if (dbgfs_index[MTK_VDEC_DBGFS_FORMAT])
 			mtk_vdec_dbgfs_get_format_type(ctx, buf, &used_len, total_len);
 	}
-	mutex_unlock(&dbgfs->dbgfs_lock);
 read_buffer:
+	mutex_unlock(&dbgfs->dbgfs_lock);
 	ret = simple_read_from_buffer(ubuf, count, ppos, buf, used_len);
 	kfree(buf);
 	return ret;
