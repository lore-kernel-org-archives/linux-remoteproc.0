Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043326;
	b=2QIQEktYIBjhPYR8KKiLhxG+F+q6PWz+3CD7MQqO2OA6UZq/bprJSI+lccB17EVqGD4n
	 6Z1p7Ovb7OdNs/+oC7dcYtOB2mZNlYtEgDPeNd5OdRL86izGTP3RxcdtlGFaIv/mmSb8x
	 fgssGyCufg6oqNl+7vhSvNUtJIscJxtSKrepB2dKoDH1pbC9RQ7jynSZYSkySiiwiK86q
	 gnwALp/dxi6v6roZ5VzcEdlRmFqaiFizvE/QXE68EaRNjU2xHVGHh/lEGLjaq1ftaSM1a
	 s6ElzmiuHLR5a77oATgZw++h0hiAHISkL9BOFBcBDeojmkl31EBrjrzRtV2IOnxsTkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043326;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OksErLxCpLWnd3Px4ADZOsxT1e1XOrpIvnBgfzZg5RU=;
	b=oQig5JUK1mXhY27P9l4BCCUGDQbhdNHSOG3iwK0818v8ZTnaen+MxLMd7mWFEFZzZx3E
	 4Sgoy8PxK7u3XeQ5GMRu+BATbsPwDAhDDQCd0xkrxhtY1yZrUF0G7ccQeHjsnGmrbkIcX
	 jmE5l70XapwHMMVmMIQ+L9XZr9D5pam8cSWmQD7TRvAaxNyOw3ajsuosgO7b9dJORypE+
	 oaoKcCHJhifqcXZO/DwZsBP6AaPBeoDRzqmMiASy4xuxFClEX5uQhIVGDnKP/P7WWHFoJ
	 KyenZaAGa4lZGQgtyqwUsR2yLTj+OR/zYS6RXli0T62ZZ3V+ioT4ZT9FqY0QdUXHxog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlPnw6EA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700D8606A31A;
	Wed, 23 Dec 2026 16:28:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlPnw6EA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 932041F000D9;
	Wed, 23 Dec 2026 16:28:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043326;
	bh=OksErLxCpLWnd3Px4ADZOsxT1e1XOrpIvnBgfzZg5RU=;
	h=From:To:Cc:Subject:Date;
	b=OlPnw6EAhPxBb/YHeJvt1X8qzxWZg+LivI25fdYUpKKSM0N+5PTj+2c5o+6D8yFhz
	 gaIG0FyDyXwwafb5q9T2OzPgwykS6zsxJfx1MmkWm/gYtTLsr8UmQs44XVOXm4X3GV
	 xTPwX/1NdCCzlY//DakpoEPPZp0uvpMiL1nMVmCwDb86/mNa+jDA+aOBZcadpwjnud
	 qGrOpl16CzJTqDijQgCLUgVzPe+7befnBI/L959wCMolmkBxGs5UogoQWGctl63co9
	 VHhcLE2kaFP1cICT9Kh2jB+IYn0jxZdTkKUqQ1FTt/q8M8/HEwke0dE3XnU9MIPniA
	 +HeeOQO7wonkw==
From: Bjorn Andersson <andersson@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lee Jones <lee@kernel.org>,
	Francesco Valla <francesco@valla.it>,
	Atul Akella <atul.akella@gmail.com>,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>,
	Chrispine Tinega <dev@chrispinetinega.com>,
	Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>,
	Richard Acayan <mailingradian@gmail.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Yonghao Zhang <hyz3367@gmail.com>,
	Bhargav Joshi <j.bhargav.u@gmail.com>,
	Hari Nagalla <hnagalla@ti.com>,
	Ian Rogers <irogers@google.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Richard Leitner <richard.leitner@linux.dev>,
	Rob Herring <robh@kernel.org>,
	Sailesh Nandanavanam <saileshnandanavanam@gmail.com>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Weidong Wang <weidongw@illinois.edu>,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [GIT PULL] remoteproc updates for v7.5
Date: Wed, 23 Dec 2026 10:28:42 -0600
Message-ID: <20261223162842.42775-1-andersson@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/remoteproc/linux.git tags/rproc-v7.5

for you to fetch changes up to 7ad834322f1d5d4dc923aa6399346b4bfaab19a9:

  dt-bindings: remoteproc: ti,k3-r5f-rproc: Clarify AM64x Single-CPU mode requirements (2026-12-17 09:14:08 -0600)

----------------------------------------------------------------
remoteproc updates for v7.5

Report crashes on TI K3 remote cores booted by Linux and enable recovery
by default for Linux-booted M4F cores. Convert the Keystone remoteproc
and syscon reset bindings to DT schema and clarify AM64x R5F single-CPU
mode requirements.

Fix remoteproc virtio device and buffer lifetimes across teardown,
failed starts, and crash recovery. Reset firmware resource-table vring
addresses on release and guard startup cleanup when no stop callback
is available.

Harden firmware loading and address translation by bounding ELF program
headers and segments, avoiding overflow in core and TI address checks,
and tightening MediaTek SCP bounds checks. Bound firmware carveout name
formatting.

Use the shared ELF loader for i.MX DSPs and correct DSP memory fills.
Use reset controls for the i.MX8ULP DSP, document and use named i.MX
remoteproc memory regions, and fix i.MX SCU error cleanup and mailbox
shutdown ordering.

Add Qualcomm SDM670 ADSP support and its binding. Fix Qualcomm modem
proxy regulator sizing and device tree reference handling, and keep
metadata buffers out of the DMA allocator if reclaim from the modem
fails. Fix OMAP timer cleanup on startup failure.

----------------------------------------------------------------
Anup Vishwakarma (2):
      remoteproc: qcom_q6v5_mss: Release OF node references in init_mem
      remoteproc: qcom_q6v5_mss: Fix proxy regulator array overflow

Atul Akella (3):
      remoteproc: mtk_scp: Fix bounds check in mt8183_scp_da_to_va()
      remoteproc: mtk_scp: Fix bounds check in mt8192_scp_da_to_va()
      remoteproc: core: Fix integer overflow in rproc_da_to_va() bounds check

Bhargav Joshi (1):
      dt-bindings: remoteproc: ti,keystone-rproc: Convert to DT schema

Chrispine Tinega (2):
      remoteproc: k3: Report a remote crash to the remoteproc core
      remoteproc: k3-m4: Enable crash recovery for a core Linux booted

Francesco Valla (6):
      remoteproc: virtio: Cleanup rproc_add_virtio_dev error path
      remoteproc: virtio: Replace commas with semicolons
      remoteproc: virtio: Decouple vdev from the parent pdev
      remoteproc: virtio: Rework memory release
      remoteproc: virtio: Drop rvdevs list and associated functions
      remoteproc: virtio: Stop de-referencing pdev from its children

Hari Nagalla (1):
      dt-bindings: remoteproc: ti,k3-r5f-rproc: Clarify AM64x Single-CPU mode requirements

Ian Rogers (1):
      remoteproc: core: Format firmware carveout rsc->name with %.*s

Laurentiu Mihalcea (2):
      dt-bindings: remoteproc: imx_rproc: Document memory-region-names to avoid implicit ABI
      remoteproc: imx_rpoc: Use memory-region-names to avoid implicit ABI

Lee Jones (7):
      remoteproc: core: Fix integer overflow in rproc_check_carveout_da()
      remoteproc: k3: Fix integer overflow in k3_rproc_da_to_va()
      remoteproc: omap: Fix integer overflow in omap_rproc_da_to_va()
      remoteproc: elf_loader: Fix overflow in rproc_elf_load_segments()
      remoteproc: imx_rproc: Register SCU cleanup after resource acquisition
      remoteproc: imx_dsp_rproc: Fix pointer stride in imx_dsp_rproc_memset()
      remoteproc: imx_dsp_rproc: Fix off-by-one bitmask for trailing bytes

Philipp Zabel (1):
      remoteproc: stm32_rproc: Do not request reset by index

Richard Acayan (2):
      dt-bindings: remoteproc: qcom: adsp: Add SDM670 ADSP compatible
      remoteproc: qcom: pas: Add SDM670 ADSP support

Richard Leitner (1):
      remoteproc: imx_rproc: Revert channel freeing order in imx_rproc_free_mbox

Rob Herring (Arm) (1):
      dt-bindings: reset: Convert the ti,syscon-reset binding to DT schema

Sailesh Nandanavanam (1):
      remoteproc: debugfs: Use sysfs_streq() for write parsing

Shengjiu Wang (3):
      dt-bindings: dsp: fsl,dsp: Document debug reset control
      dt-bindings: dsp: fsl,dsp: Require resets for i.MX8ULP
      remoteproc: imx_dsp_rproc: Use reset controller for i.MX8ULP

Suyuan Wang (1):
      remoteproc: omap: Fix cleanup after timer start failure

Uwe Kleine-König (2):
      remoteproc: elf_loader: Create new callback for copying segments to remote cpu
      remoteproc: imx_dsp_rproc: Implement .memcpy_tova()

Weidong Wang (1):
      remoteproc: elf_loader: Bound the program header table

Yonghao Zhang (2):
      remoteproc: core: Reset freed vring entries to FW_RSC_ADDR_ANY
      remoteproc: core: Guard against a missing stop() in rproc_start()

Yuho Choi (1):
      remoteproc: qcom_q6v5_mss: Leak metadata buffer if reclaim fails

 Documentation/devicetree/bindings/dsp/fsl,dsp.yaml |   4 +
 .../bindings/remoteproc/fsl,imx-rproc.yaml         |  11 ++
 .../devicetree/bindings/remoteproc/qcom,adsp.yaml  |  15 ++
 .../bindings/remoteproc/ti,k3-r5f-rproc.yaml       |   7 +-
 .../bindings/remoteproc/ti,keystone-rproc.txt      | 182 -------------------
 .../bindings/remoteproc/ti,keystone-rproc.yaml     | 126 +++++++++++++
 .../devicetree/bindings/reset/ti,syscon-reset.yaml |  58 ++++++
 .../devicetree/bindings/reset/ti-syscon-reset.txt  |  91 ----------
 drivers/remoteproc/imx_dsp_rproc.c                 | 202 ++++++---------------
 drivers/remoteproc/imx_rproc.c                     |  55 ++++--
 drivers/remoteproc/mtk_scp.c                       |  32 ++--
 drivers/remoteproc/omap_remoteproc.c               |  22 ++-
 drivers/remoteproc/qcom_q6v5_mss.c                 |   9 +-
 drivers/remoteproc/qcom_q6v5_pas.c                 |  16 ++
 drivers/remoteproc/remoteproc_core.c               |  89 +++++----
 drivers/remoteproc/remoteproc_debugfs.c            |  33 ++--
 drivers/remoteproc/remoteproc_elf_loader.c         |  83 +++++----
 drivers/remoteproc/remoteproc_internal.h           |   4 +-
 drivers/remoteproc/remoteproc_virtio.c             |  58 +++---
 drivers/remoteproc/stm32_rproc.c                   |   4 +-
 drivers/remoteproc/ti_k3_common.c                  |  39 ++--
 drivers/remoteproc/ti_k3_m4_remoteproc.c           |   6 +-
 include/linux/remoteproc.h                         |  17 +-
 23 files changed, 556 insertions(+), 607 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/remoteproc/ti,keystone-rproc.txt
 create mode 100644 Documentation/devicetree/bindings/remoteproc/ti,keystone-rproc.yaml
 create mode 100644 Documentation/devicetree/bindings/reset/ti,syscon-reset.yaml
 delete mode 100644 Documentation/devicetree/bindings/reset/ti-syscon-reset.txt
