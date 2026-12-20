Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760892;
	b=zV7RtxOtsvYy0LYLa/7T13QGYzg9v1Jxr1SfDJSXcTpDtt53TtD1N3p8YH/lfXitUfYR
	 1ZI+Xb3gP9QbTthLFuEWIfqh2oMn9l+iHPciI7XNFN7PJD0Q13aO1q17sQa0thWdqKUG7
	 AqqAL0Dqok6rQlzlcbcDxj2fwPwM0nwWnoyDiz+dRUzVqXY4xTE80xEdK+Sh1Rf9jgJwV
	 /5yLKCFbm7tOipLzuozo7otLymrcHC9R38ep7gTlT65RyvLi7dQIhqDj7ed3hWtREMRE1
	 7iso0UOi9tb0CydYVYcD4ZXXU1Lm7sAm02QzYzLriWsbmA2Y9Sxss5l1p3cxc3pQLBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760892;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=Mav6qEAs7optLjnPgR8xiF1V2B3nbosYevm9qj25ok0=;
	b=tKBD/IwRSVhtvK/5Mmssc6r/NfP6+g9M/HAZNhp0vLjhR8Pz/v4OL4bGlU5ATOQii6zT
	 6g6FflrphMgRXuxLbdTwAd5xWFN1zAEZ25Yy2Ze51gzbCIPYExkyH+R3wkwKCTX4b0dwA
	 viAknOO0qzSXBwviRn7jx/8JrKa/2piiB4kuPTVAF6rIwqCDXO3b9u5si5j2ZH7cvov5H
	 tRhayH5y7vFND7Xlqy2fTUam7GAUgvY4ZjSr000uTY/CsjxRm0VTm/6b3idrsX9KkBeZ7
	 iPVrHjjJKK8G/UcvbYygOO1QDHVA5wblUiujT1lmOeJi8rzn97xWC1gXPfiR60+SnoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=fail reason="signature verification failed" header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=m82DPMly;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 564A160A6F7F;
	Sun, 20 Dec 2026 10:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 564A160A6F7F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=m82DPMly
X-UUID: 5258a450fc5c11f1b9cf3d4034dccee2-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=sJA6rp8X/qT1ClEcgL7cN7gMMx1wLfwKSfEQl1V7UNY=;
	b=m82DPMly8AolPY4BoJD9mus4cifS6Md5yQM/rD/kDE369C6bik8P4KLdO3nuvUFb1sOWL4s/vhj8Jn1n232S9LEljGi2TOoIMGRZ3UcZYFtwwPTFy/rmLX/VxcqkXJWYW/pxGHZNjn5EF1tA7LsR6LoxvPdw45T70vF6SArlfR0=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:86f52251-d85c-4193-a8db-ba4b5f38509e,IP:0,U
	RL:0,TC:0,Content:-5,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTI
	ON:release,TS:-30
X-CID-META: VersionHash:d36851b,CLOUDID:e6df9e5d-015b-4567-a751-877975c3a545,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:2,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,
	COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 5258a450fc5c11f1b9cf3d4034dccee2-20261220
Received: from mtkmbs11n2.mediatek.inc [(172.21.101.187)] by mailgw01.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 654646107; Sun, 20 Dec 2026 18:01:27 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 mtkmbs11n1.mediatek.inc (172.21.101.185) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:01:26 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:01:24 +0800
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
Subject: [PATCH 31/34] media: mc: finish request bookkeeping before driver request free
Date: Sun, 20 Dec 2026 18:00:25 +0800
Message-ID: <20261220100028.2627682-32-kyrie.wu@mediatek.com>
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

Decrement num_requests before calling a custom req_free callback. That
callback can drop the last reference to the allocation containing the
media_device, making the subsequent counter update a use-after-free.

Complete media-device bookkeeping first and use only the saved module owner
after the callback. The allocation failure path already leaves all device
bookkeeping before req_free and keeps the module pinned until it returns.

Fixes: de9f0c2a1ce3 ("media: mc: add debugfs node to keep track of requests")
Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 drivers/media/mc/mc-request.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/mc/mc-request.c b/drivers/media/mc/mc-request.c
index 6de613b8cfdd..bbddb2af3943 100644
--- a/drivers/media/mc/mc-request.c
+++ b/drivers/media/mc/mc-request.c
@@ -73,12 +73,12 @@ static void media_request_release(struct kref *kref)
 	req->state = MEDIA_REQUEST_STATE_CLEANING;
 
 	media_request_clean(req);
+	atomic_dec(&mdev->num_requests);
 
 	if (mdev->ops->req_free)
 		mdev->ops->req_free(req);
 	else
 		kfree(req);
-	atomic_dec(&mdev->num_requests);
 	module_put(owner);
 }
 
