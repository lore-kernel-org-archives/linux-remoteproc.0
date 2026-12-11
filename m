Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957139;
	b=k3JYoKAg9dma2zbmxRRmZ6fBFBmy9ZVM0WdmajhUk4dKL44G37LiEu7d/qrJ2x68wdIo
	 txp2uY8tBtkfSOj1bOV2KiSoBic/tuM079JAwyAGAqHnuHWMcF39PxWKhmPya00I2DHvK
	 M1DVGXtApq0fZktPE50Yq3ngxwj5tCyncwHN2QiaSygsk4ZUG709Qw89z4SFPTSqlzB+S
	 4afAy1rtFbbmfdV6gQCQYptiXsIT6Q5Ju+zMTrvTy9fzcCHdZJPuk3WUpqghwM/91fG3x
	 VaRh1OABxlH3tsBXGEJ8/PBfUHVuCUf3uOlo4BajhBK5n7txmY6wAUNANn0KfbAfHrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957139;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=s+Ncqtb7z7Oqo1Of1dKW6pVocj4dqLfQE3ahPi0dsFw=;
	b=JIyO6Xw0yvcYfqJu1cs+v8/YfNY8dNR7US8polhV3y+aOZT4VSW4QbhAOrER96MrJwUs
	 gNg5qyMJZZD+6vHWLVTfx+5UPOFe7U81TP7XoiEEBFRVaP95Io8u7qHhbQJ15+WGZ24x9
	 iUO2ZLnx8/TSc2p1jtwcxRVYhyQ5f22xYgjqHU02EStjFmgvT0Jh0AcwNZvp8abGtqOWY
	 bCocb1FeUotQrkKSUUfyEIljlC1oH2kVUWjuE/4XCVMAPqlmcQHNWNutVEIHubHNSbwaB
	 e+j58UtNPJN6s9gelncRmveZtz3pmq96gIhsgYBC57kQ3/SdUheOB/ZPnMCmfprPWoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=noHHU6pS;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01EDC606A31D;
	Fri, 11 Dec 2026 02:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01EDC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=noHHU6pS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=s+Ncqtb7z7Oqo1Of1dKW6
	pVocj4dqLfQE3ahPi0dsFw=; b=noHHU6pS7y6jH07ImQJJJqCW3Fzb4efGCy3XK
	jXuQYwhwFENrxOeFlRXrsrg9t5tnW+F5F35eZb/W3m5wKsMKvwsmHtZH9ePg6RMS
	G+BWquq4bAEqHMs4UJDki4x4ZHHHbkCrV9J/dwvLfN6o9qz3xYMXzETrJrExXk+j
	Xjvn1w=
Received: from [127.0.1.1] (unknown [114.214.195.61])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgC3Ki_HYxtrnztPAQ--.3419S2;
	Fri, 11 Dec 2026 10:45:28 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Cc: linux-remoteproc@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH] remoteproc: qcom_q6v5_pas: Release DTB firmware after loading it
Date: Fri, 11 Dec 2026 10:45:27 +0800
Message-ID: <179695712781.3183154.10711971775184402960@mail.ustc.edu.cn>
In-Reply-To: <c9cb6609-0064-4b6b-b559-838c7c8ea3c8@oss.qualcomm.com>
References: <20261127064025.1948456-1-gopikrishna.garmidi@oss.qualcomm.com>
 <179630942234.3310566.12465022023187939621@mail.ustc.edu.cn>
 <c9cb6609-0064-4b6b-b559-838c7c8ea3c8@oss.qualcomm.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:3pYKCgC3Ki_HYxtrnztPAQ--.3419S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYV7k0a2IF6F4UM7kC6x804xWl14x267AK
	xVWUJVW8JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26F1j
	6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIE14v26r
	xl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv
	0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z2
	80aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkIecxEwVAF
	wVW8JwCF04k20xvY0x0EwIxGrwCF54CYxVCY1x0262kKe7AKxVWUAVWUtwCFx2IqxVCFs4
	IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1r
	MI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJV
	WUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j
	6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYx
	BIdaVFxhVjvjDU0xZFpf9x07j5wIDUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARERB2sbNiQAUgA7sN

Ours is withdrawn (<179636582424.1319810.274845245692270149@mail.ustc.edu.cn>); your series stands.

Prepared with AI assistance; reviewed and edited by me.

