Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050514;
	b=WZ3EfxgBclMaNeh/cT2uQ83qPROlTABcWObqM1WSou4Yh/jtmjApEf9aJXmGfaB51EAB
	 MfVNnwy6DdX1M2pojCs5qf8PilXWErTZtr8OTEnBFdgHHLkTNvlOeBza2yPVlDKIJbjgC
	 NpqRKJooWPdMUsttpoKOuBmICoFws/KY/nL8aypzS1nTtTN7e2FFn7qrBORtnc0p6DIsP
	 hlF2XkzKl8iBqjYnRnPlYIc7HeKSOO5cI0CJbEdpNQYhuGc75XQoze/U4Llr0Qg3YYgYZ
	 NHbzBt1FqnPfmug43ClmAJeWS0Mnoo4AkiGyFC33YQNsKrocnlXXcvnx5dnTp7AFh4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050514;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=eX4T2DtCyQH0vG1F2/FWFb9xadGSGMSKrAJQQsILnRU=;
	b=w6W+ZEQiw8j5juZEXDtFWp2ASzdFlV/nYWushBPJDHLkzIvrn/mG+pbLF+Str4XRu2Dy
	 dmSpJyMJpWN/eZnX5pLXTGIcwDsjua8ZgjTYVNCgLcFiUErJekNSj0pSnGgryVyVNIODr
	 q/7o7p5K8obQ4QsDi+FBhsGvpoOiIlr/Px2MVfxrAGG2GCe2f9Puoo4+9RSrrhdG/+3AJ
	 FpWKrWuHZ1rGNae02g+QkZQnpMdzpMla6+AB2jYebzz/Ilh8AeV1eOCgCzALrtj1VS2hh
	 1Kn1enxKIC09TW+GuGCOn+EGJk6hgsj6L3abof031YpyhFHnrtct79wW0m+2BXw7Rhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JnT8wcgX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF3D606A32A;
	Mon, 30 Nov 2026 14:55:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JnT8wcgX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE2A21F00897;
	Mon, 30 Nov 2026 14:55:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796050514;
	bh=eX4T2DtCyQH0vG1F2/FWFb9xadGSGMSKrAJQQsILnRU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JnT8wcgXUaHjSHti+PKaPCzhN7i3YE1rDGGayPeIub/OXQ2Co52yGkWJ14VyCbpRn
	 pbBwPjRcjh1ia+pXzVOs5ZxtrNYSduCnTZtWwdmj2pq4aDAZJEWnIJt2PVY7Rz1w4B
	 dbtVuPz/gpUxrphKyACtJeE8XqAIz5HcJe8UpispkVb3ezh/YuruSSMiqEUTUWV9x7
	 qFQ2jtQEZje1FcWBycccaZ8vaUnyx23/cuaEfxsxrAIUtx28KPOstFd1tn+BRYVcx7
	 AryfEBe7Q5/cfhYJN71ud/bVjiWq3anM9VF1CZKMOBXZqv9FoxmRXnS7qJ3ZCdQtWn
	 pFRndySzaCVog==
Date: Mon, 30 Nov 2026 14:55:05 +0000
From: Lee Jones <lee@kernel.org>
To: Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-kernel@vger.kernel.org, "Rob Herring (Arm)" <robh@kernel.org>,
	Sjur =?iso-8859-1?Q?Br=E6ndeland?= <sjur.brandeland@stericsson.com>,
	Alex Elder <elder@kernel.org>, Andrew Davis <afd@ti.com>,
	Beleswar Padhi <b-padhi@ti.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Brian Swetland <swetland@google.com>,
	Clement Leger <cleger@kalray.eu>,
	Daniel Baluta <daniel.baluta@nxp.com>, De Leon <x0095078@ti.com>,
	Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>,
	Guzman Lugo <fernando.lugo@ti.com>,
	Hari Kanigeri <h-kanigeri2@ti.com>, Hari Nagalla <hnagalla@ti.com>,
	HyeongJun An <sammiee5311@gmail.com>, imx@lists.linux.dev,
	Iuliana Prodan <iuliana.prodan@nxp.com>,
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
	linux-remoteproc@vger.kernel.org,
	Loic Pallardy <loic.pallardy@st.com>, Mark Grosen <mgrosen@ti.com>,
	Ohad Ben-Cohen <ohad@wizery.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Peng Fan <peng.fan@nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rishabh Bhatnagar <rishabhb@codeaurora.org>,
	Robert Tivy <rtivy@ti.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Siddharth Gupta <sidgup@codeaurora.org>, Suman Anna <s-anna@ti.com>,
	Tero Kristo <t-kristo@ti.com>, Uday Khare <udaykhare77@gmail.com>
Subject: Re: [PATCH 00/10] remoteproc: Assorted bug fixes across remoteproc
 core and drivers
Message-ID: <20261130145505.GC90630@joneslee-mac.roam.internal>
References: <20261123172140.3547896-1-lee@kernel.org>
 <awmyfo4HYoQ2dqKT@p14s>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <awmyfo4HYoQ2dqKT@p14s>

On Fri, 27 Nov 2026, Mathieu Poirier wrote:

> Hi,
> 
> On Mon, Nov 23, 2026 at 05:20:44PM +0000, Lee Jones wrote:
> > These issues were reported by Sashiko.
> > 
> > None of these changes have been tested on physical hardware.
> > 
> > Cc: "Rob Herring (Arm)" <robh@kernel.org>
> > Cc: "Sjur Brændeland" <sjur.brandeland@stericsson.com>
> > Cc: Alex Elder <elder@kernel.org>
> > Cc: Andrew Davis <afd@ti.com>
> > Cc: Beleswar Padhi <b-padhi@ti.com>
> > Cc: Bjorn Andersson <andersson@kernel.org>
> > Cc: Brian Swetland <swetland@google.com>
> > Cc: Clement Leger <cleger@kalray.eu>
> > Cc: Daniel Baluta <daniel.baluta@nxp.com>
> > Cc: De Leon <x0095078@ti.com>
> > Cc: Fabio Estevam <festevam@gmail.com>
> > Cc: Frank Li <Frank.Li@nxp.com>
> > Cc: Guzman Lugo <fernando.lugo@ti.com>
> > Cc: Hari Kanigeri <h-kanigeri2@ti.com>
> > Cc: Hari Nagalla <hnagalla@ti.com>
> > Cc: HyeongJun An <sammiee5311@gmail.com>
> > Cc: imx@lists.linux.dev
> > Cc: Iuliana Prodan <iuliana.prodan@nxp.com>
> > Cc: linux-arm-kernel@lists.infradead.org
> > Cc: linux-arm-msm@vger.kernel.org
> > Cc: linux-remoteproc@vger.kernel.org
> > Cc: Loic Pallardy <loic.pallardy@st.com>
> > Cc: Mark Grosen <mgrosen@ti.com>
> > Cc: Mathieu Poirier <mathieu.poirier@linaro.org>
> > Cc: Ohad Ben-Cohen <ohad@wizery.com>
> > Cc: Oleksij Rempel <o.rempel@pengutronix.de>
> > Cc: Peng Fan <peng.fan@nxp.com>
> > Cc: Pengutronix Kernel Team <kernel@pengutronix.de>
> > Cc: Rishabh Bhatnagar <rishabhb@codeaurora.org>
> > Cc: Robert Tivy <rtivy@ti.com>
> > Cc: Sascha Hauer <s.hauer@pengutronix.de>
> > Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
> > Cc: Siddharth Gupta <sidgup@codeaurora.org>
> > Cc: Suman Anna <s-anna@ti.com>
> > Cc: Tero Kristo <t-kristo@ti.com>
> > Cc: Uday Khare <udaykhare77@gmail.com>
> > 
> > Lee Jones (10):
> >   remoteproc: core: Fix integer overflow in rproc_check_carveout_da()
> >   remoteproc: k3: Fix integer overflow in k3_rproc_da_to_va()
> >   remoteproc: omap: Fix integer overflow in omap_rproc_da_to_va()
> >   remoteproc: elf_loader: Fix overflow in rproc_elf_load_segments()
> >   remoteproc: imx_rproc: Avoid stale mailbox pointers on request failure
> >   remoteproc: imx_rproc: Register SCU cleanup after resource acquisition
> >   remoteproc: qcom: Clear glink->node on allocation failure
> >   remoteproc: qcom: Skip unregistering uninitialised SSR subdevice
> >   remoteproc: imx_dsp_rproc: Fix pointer stride in
> >     imx_dsp_rproc_memset()
> >   remoteproc: imx_dsp_rproc: Fix off-by-one bitmask for trailing bytes
> >
> 
> Other than patches 7 and 8 that will be handled by Bjorn, I have applied this
> set.

Thank you Mathieu.  I hope that you are well.

-- 
Lee Jones
